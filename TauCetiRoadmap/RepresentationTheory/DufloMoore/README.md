# Roadmap: Duflo–Moore operators for square-integrable representations

**Summary.** Let a locally compact group act unitarily, strongly continuously and
topologically irreducibly on a complex Hilbert space. Fix a regular left Haar measure.
If the matrix coefficient of one pair of nonzero vectors belongs to L², a unique positive
self-adjoint operator on the space of the representation describes the inner products of
all square-integrable coefficients. Its domain consists exactly of the admissible windows.
Translating a window scales the operator by the square root of the modular character.
For a unimodular group the operator is a scalar determined by the formal degree.

Tau Ceti's continuous unitary representation theory supplies the coefficient maps and Schur's
lemma. Its unbounded operator theory supplies the graph and adjoint constructions.
The scalar specialization connects the result to the formal degree used by
[VonNeumannAlgebras Layer 9](../../VonNeumannAlgebras/README.md).
Layer 1 builds the admissible domain from one coefficient. Layer 2 constructs the operator
and gives its covariance, right Haar formula and scalar specialization.

## Conventions

Write $W_u a(x)=⟨π(x)u,a⟩$, conjugate-linear in the window $u$ and linear in the signal $a$.
Write $μ$ for the fixed regular left Haar measure on the Borel sets of $G$ and
$δ(g)$ for the scalar in $(R_g)_*μ=δ(g)μ$, where $R_g(x)=xg$.
Use the pushforward of $μ$ by inversion for the paired right Haar measure.
Strong continuity means continuity of every orbit map. Irreducibility refers to closed
invariant subspaces. All layers use the hypotheses in the summary.

## Layer 1: Admissible windows

Define a window $u$ to be admissible if $W_u a∈L²(μ)$ for every signal $a$, including
the zero window in this linear space. Use the existing submodule
`ContRepresentation.squareIntegrableVectors` and its linear coefficient map `coeffLp`.
For an admissible window, `continuous_coeffLp` gives boundedness.
Prove the one-coefficient criterion: if $a≠0$ and $W_u a∈L²(μ)$, then $u$ is admissible.
Prove that admissible windows form a dense, translation-invariant subspace when one
such window is nonzero.

For the criterion, fix the window and take the maximal signal operator into L².
Its graph is closed by almost-everywhere subsequence convergence, and it intertwines the
representation with left translation. Schur's lemma applied to the first graph projection
times its adjoint makes this product scalar. A nonzero signal in the domain forces the
scalar to be nonzero, hence the projection is onto. For density in the window variable,
use right translation of the coefficient and irreducibility.

*Needs:* Tau Ceti square-integrable vectors, left regular representation, Hilbert graph spaces,
unitary Schur lemma and right translation of regular Haar measure; Mathlib L² convergence.

## Layer 2: Orthogonality and covariance

### 2.1 The operator on the admissible domain

Construct a unique positive self-adjoint operator $C$ whose domain consists exactly of the
admissible windows. For every pair of admissible windows $u,v$ and all signals $a,b$, prove

~~~math
\int_G \overline{W_u a(x)}\, W_v b(x)\, d\mu(x)
= \langle C v,C u\rangle \langle a,b\rangle .
~~~

Give both the integral identity and the inner product of the existing L² coefficient maps.
For a construction, fix a unit signal $e$ and take the closed linear operator
$Tu=\overline{W_u e}$ into L² on its maximal domain. Layer 1 identifies that domain.
Apply the closed-operator polar decomposition to this map from the representation space
to L². Its modulus $C=|T|$ has the same domain as $T$, and $‖Cu‖=‖Tu‖$ because the polar
factor is isometric on the closure of the range of $C$. Schur's lemma and polarization
give the mixed identity. For uniqueness, evaluate the identity at $a=b=e$. Two candidate
operators then have the same domain and the same closed form. Their adjoint products
represent that form and hence coincide. Taking the unique positive square root gives
equality of the operators.

*Needs:* Layer 1; VonNeumannAlgebras V10.ClosedOperators; Mathlib complex polarization.

**Check.** Let the trivial group act on ℂ with Haar mass one. The identity operator
satisfies the formula. With windows $u=1$, $v=i$ and signals $a=b=1$, the integral
is $-i$, agreeing with $⟨i,1⟩$. Interchanging the windows on the right would give $i$.

### 2.2 Modular covariance and the inverse

Prove that $C$ is injective with dense range. Both $C$ and its inverse have invariant
domains, and on their respective domains prove

$$
Cπ(g)u=δ(g)^{1/2}π(g)Cu,\qquad
C^{-1}π(g)y=δ(g)^{-1/2}π(g)C^{-1}y.
$$

For the paired right Haar measure prove the orthogonality formula of §2.1 with both
coefficients evaluated at $x^{-1}$. The window operator in this formula is $C$.

*Needs:* §2.1; Tau Ceti modular character and unitary conjugation of partial operators;
Mathlib inversion of measures.

**Check.** In the positive affine group, right multiplication by the dilation $(2,0)$
sends $(a,b)$ to $(2a,b)$. The pushforward of the left Haar density $a^{-2}da db$ is
twice that density. Thus right translation doubles the squared coefficient norm, and the
covariance factors for $C$ and its inverse are respectively $√2$ and $1/√2$.
See [SpecialFunctionsGroupModels §0.2](../../SpecialFunctionsGroupModels/README.md#02-solvable-and-nilpotent-groups-in-coordinates).

### 2.3 Agreement with scalar formal degree

Given `ContRepresentation.HasFormalDegree π μ d`, prove that $C$ has full domain and
$Cu=d^{-1/2}u$ everywhere. For unimodular $G$, take a nonzero admissible window $u$ from Layer 1.
Admissibility fixes $u$ in the first slot of the coefficient. The scalar formal-degree
theorem fixes it in the second. Inversion preserves Haar measure here, so
`IsUnitary.lintegral_enorm_inner_sq_comm` interchanges the two slots in the squared
integral and supplies the hypothesis of `IsTopologicallyIrreducible.exists_hasFormalDegree`.
The positive scalar operator with factor $d^{-1/2}$ then satisfies §2.1 by polarized
Schur orthogonality, so uniqueness identifies it with $C$.

*Needs:* §2.1; Tau Ceti scalar formal degree and polarized Schur orthogonality.

**Check.** For an irreducible unitary representation of finite dimension $n>0$ of a compact
group with Haar probability, the existing formal degree is $n$. Thus the window operator
acts by $1/\sqrt n$, and two unit vectors have squared coefficient integral $1/n$.

## Scope and ownership

The representation-specific results belong alongside `Continuous.Unitary.SquareIntegrable`.
VonNeumannAlgebras V10.ClosedOperators supplies the general polar decomposition.
VonNeumannAlgebras Layer 9 uses the scalar formal degree for its lattice dimension formula.
The compatibility theorem in §2.3 uses that same normalization.

## Exact supplier contracts

### From continuous unitary representation theory

Use `ContRepresentation`, `IsTopologicallyIrreducible`, `IsUnitary`,
`squareIntegrableVectors`, `coeffLp` and `IsTopologicallyIrreducible.exists_hasFormalDegree`
from the continuous representation modules. Use `Continuous.LeftRegular.Basic` and
`Continuous.GraphSpace` for the action on the graph, and `Continuous.Unitary.Schur.Basic`
for scalar endomorphisms. The polarized scalar relation is in
`Continuous.Unitary.Schur.Orthogonality`.

### From measure and operator theory

Use `Measure.modularCharacter` and the regular-Haar right-translation formula in
`TauCeti.MeasureTheory.Group.ModularCharacter`. Use Mathlib's `LinearPMap` for operators
with domains.

### From VonNeumannAlgebras

Use the closed-operator contract in [V10.ClosedOperators](../../VonNeumannAlgebras/README.md#layer-10-affiliated-operators-and-tomitatakesaki-theory)
for the densely defined coefficient operator from the representation space to L². It supplies
the positive modulus, equality of its domain with the coefficient operator's domain, and
the polar partial isometry with initial space the closure of the range of the modulus.

## References

- M. Duflo and C. C. Moore, [*On the regular representation of a nonunimodular locally
  compact group*](https://doi.org/10.1016/0022-1236(76)90079-3), J. Funct. Anal. 21
  (1976), 209–243.
- [Reference Lean formalization](https://github.com/SimonHalvdansson/Tau-Ceti-QHA/tree/48784ef4798b09e9e8b62feb527da5bd8449643d/QHA/DufloMoore)
  of the one-coefficient criterion, mixed orthogonality, and covariance for the operator and its inverse.
