# Roadmap: finite graph connection energies

**Summary.** Put a Hermitian matrix of one fixed size at each vertex of a finite simple
graph. Transport matrices along edges by unitary conjugation. Assemble the diagonal field
and skew-Hermitian edge blocks into a matrix H. The squared Frobenius norm of its
self-commutator is eight times the energy of edge differences. The corresponding defect
of the square is eight times the energy of edge sums. Thus H is normal exactly for
parallel fields, and its square is Hermitian exactly for anti-parallel fields.

Layer 1 builds these identities, their degree budget and the scalar comparison with
GraphSpectra, using Tau Ceti's Frobenius norm identities. Layer 2 uses Mathlib's graph
walks to identify both kernels on a connected graph by evaluation at a base vertex.
Odd closed walks distinguish the two fixed-point conditions.

## Conventions

Let G be a finite simple undirected graph on V with decidable equality and adjacency.
Use one finite index type n with decidable equality for every fibre. The entries of each
block are complex. A field D assigns a Hermitian n × n matrix Dᵢ to each vertex. Write
Δ for the block diagonal of D, ∗ for conjugate transpose and ‖·‖ for the Frobenius norm.

For each edge choose one direction j → i and a unitary block Aᵢⱼ. Put Aⱼᵢ = −Aᵢⱼ∗
and set all nonedge blocks, including the diagonal, to zero. Use the coordinate order
(fibre, vertex) for the flattened matrix H = Δ + A. All targets use these hypotheses
unless explicitly generalized. Connectivity is needed only for extension from one vertex.

## Layer 1: The two energies

### 1.1 Assembly and edge transport

Define the link conditions and the assembled matrix. Give entry formulas for addition,
adjoint, multiplication by Δ on either side and the sum of squared block norms.
Prove A∗ = −A. On edges define Tᵢⱼ(X) = Aᵢⱼ X Aᵢⱼ∗. Prove that Tᵢⱼ is a real-linear
isometry on Hermitian matrices with inverse Tⱼᵢ. In particular reversing an edge
preserves each of ‖Dᵢ − Tᵢⱼ(Dⱼ)‖ and ‖Dᵢ + Tᵢⱼ(Dⱼ)‖. Apply the inverse transport
and use invariance of the norm under negation for the difference.

*Needs:* Mathlib block diagonal matrices, conjugate transpose and unitary matrices.

**Check.** On an edge Aⱼᵢ Aᵢⱼ = −I. Conjugation by this product is the identity.

### 1.2 Edge counting and the factor eight

Define E₋ and E₊ by one term per undirected edge, using either orientation. In ordered
coordinates the definitions are

```text
E₋ = (1/2) ∑ᵢ ∑ⱼ adjacent to i ‖Dᵢ − Tᵢⱼ(Dⱼ)‖²
E₊ = (1/2) ∑ᵢ ∑ⱼ adjacent to i ‖Dᵢ + Tᵢⱼ(Dⱼ)‖².
```

Prove equivalence with the undirected sums, nonnegativity and the two identities

```text
‖HH∗ − H∗H‖² = 8 E₋
‖H² − (H∗)²‖² = 8 E₊.
```

Expand the defects as 2(AΔ − ΔA) and 2(ΔA + AΔ). Their edge blocks, divided by
two, are (Tᵢⱼ(Dⱼ) − Dᵢ)Aᵢⱼ and (Dᵢ + Tᵢⱼ(Dⱼ))Aᵢⱼ. Right multiplication by the
unitary preserves norms. Squaring gives a factor of four. Counting both orientations gives another factor
of two. See [C1] and [C2].

*Needs:* §1.1 and Tau Ceti matrix Frobenius norm identities.

### 1.3 Degree budget

For arbitrary complex vertex matrices, prove
E₋ + E₊ = 2 ∑ᵢ deg(i) ‖Dᵢ‖². On an edge apply the parallelogram law to Dᵢ and
Tᵢⱼ(Dⱼ). Each endpoint contributes twice its squared norm on each incident edge.
Reindex the finite sum by endpoints, including vertices of degree zero. See [C2].

*Needs:* §1.2 and Mathlib degree, neighbour finsets and the parallelogram law.

### 1.4 Vanishing and scalar specialization

For Hermitian vertex matrices prove both chains of equivalences.

- H is normal iff E₋ = 0 iff Dᵢ = Tᵢⱼ(Dⱼ) on every edge (parallel).
- H² is Hermitian iff E₊ = 0 iff Dᵢ = −Tᵢⱼ(Dⱼ) on every edge (anti-parallel).

Use the two identities, the adjoint of a square and vanishing of each nonnegative
summand. For one-dimensional fibres identify D with a real vector d. Unitary scalar
conjugation acts trivially, so E₋ = dᵀLd and E₊ = dᵀQd for the Laplacian and
signless Laplacian respectively. See [C1], [C2] and GraphSpectra §1.1.

*Needs:* §1.2 and GraphSpectra §1.1.

**Check.** For one scalar edge with vertex values 2 and 3 and link 1, the energies
are 1 and 25. The squared defects are 8 and 200. On an edgeless graph every
Hermitian field satisfies both criteria.

## Layer 2: Kernels and holonomy

### 2.1 Ordered walk products

For a walk p from b to v let W(p) multiply the edge blocks with the first step on the
right. Give the empty walk product I, the single-step formula W(b → v) = Aᵥᵦ,
the concatenation law W(p followed by q) = W(q)W(p), unitarity, and
W(reverse p) = (−1)^length(p) W(p)∗. Prove all five by induction.
Write T(p)X = W(p)XW(p)∗. Show that T and the signed transport
S(p) = (−1)^length(p) T(p) both compose along walks and invert on reversal.
The sign in S multiplies the transported matrix itself. See [C3].

*Needs:* §1.1 and Mathlib simple graph walks, append, reverse and length.

### 2.2 Evaluation and extension

Assume G connected and fix b in V. Prove that evaluation D ↦ Dᵦ gives real-linear
equivalences from the two spaces of Hermitian fields to the following subspaces.

- The kernel of E₋ corresponds to Hermitian X with T(p)X = X for every walk p from b to b.
- The kernel of E₊ corresponds to Hermitian X with S(p)X = X for every walk p from b to b.

For either sign prove the field equations along walks by induction. Conversely,
transport X from b to each v along a chosen walk. Following one choice by the reverse
of another gives a based loop, so the result is independent of that choice. Appending
an edge gives the field equation. The empty walk recovers X, and connectivity forces
uniqueness. Prove closure under real linear combinations and package these inverse
maps as linear equivalences. See [C3] and [C4].

*Needs:* §1.4 and §2.1 and Mathlib connected graphs and linear equivalences.

**Check.** On a scalar triangle a length-three loop forces X = −X in the second
kernel, so only zero extends. In the first kernel every real constant extends.

### 2.3 Bipartite exchange

Given a two-colouring with distinct colours on adjacent vertices, negate D on one
colour class. Prove that this involution exchanges E₋ and E₊ and restricts to a
real-linear equivalence of their kernels. Exactly one endpoint changes sign on
each edge. Connectivity is unnecessary. See [C2].

*Needs:* §1.2 and §1.4.

**Check.** On one edge the anti-parallel scalar field (d, −d) has H² = (d² − 1)I.

## Scope and ownership

This roadmap owns the skew block assembly, both block computations, the incidence
budget, ordered walk transport, the two extension theorems and the colour swap.
Tau Ceti's simple graph cohomology holonomy uses commutative coefficients.
CoboundaryExpansion studies inverse-reversing group cochains and triangle holonomy.
Here the raw blocks reverse with a minus sign and their products can be
noncommutative. The induced conjugations have inverse reversal. Twisted Bass
formulas and applications to projectors or arithmetic are outside this roadmap.

## Exact supplier contracts

### From Mathlib

Use finite simple graphs, neighbour finsets, degree, walks, connectivity, block
diagonals, Hermitian and unitary matrices, star normality and real linear equivalences.

### From Tau Ceti

Use `TauCeti.Analysis.Matrix.Frobenius` for the squared entry sum and invariance
of the Frobenius norm under unitary multiplication and conjugation in Layer 1.

### From GraphSpectra

Use [GraphSpectra §1.1](../GraphSpectra/README.md#11-quadratic-forms-edge-decompositions-and-incidence)
for the scalar Laplacian and signless Laplacian edge formulas in §1.4.

## References

Jeromie Beasley, [*Non-Normality Is Connection Energy*, v15](https://zenodo.org/records/23787997).
The declaration locators below refer to the [Lean companion at b6d82acd](https://github.com/dicipler-pixel/nonnormality-connection-energy-lean/tree/b6d82acd349a3c3cdee9b1913d327873e4a5fbec/NonNormality).

- [C1] [SelfCommutator](https://github.com/dicipler-pixel/nonnormality-connection-energy-lean/blob/b6d82acd349a3c3cdee9b1913d327873e4a5fbec/NonNormality/SelfCommutator.lean#L137-L190),
  `norm_sq_selfCommutator_div_eight` and `isStarNormal_iff_isParallel`.
- [C2] [Opposite](https://github.com/dicipler-pixel/nonnormality-connection-energy-lean/blob/b6d82acd349a3c3cdee9b1913d327873e4a5fbec/NonNormality/Opposite.lean#L174-L389),
  `norm_sq_mul_self_sub_conjTranspose_mul_self_div_eight`,
  `mul_self_eq_conjTranspose_mul_self_iff_isAntiParallel`,
  `connectionEnergy_add_oppositeEnergy_eq_degree` and `connectionEnergy_eq_oppositeEnergy_of_bipartite`.
- [C3] [Holonomy](https://github.com/dicipler-pixel/nonnormality-connection-energy-lean/blob/b6d82acd349a3c3cdee9b1913d327873e4a5fbec/NonNormality/Holonomy.lean#L44-L245),
  `holonomy` and `parallelSectionsEquivHolonomyFixed`.
- [C4] [AntiHolonomy](https://github.com/dicipler-pixel/nonnormality-connection-energy-lean/blob/b6d82acd349a3c3cdee9b1913d327873e4a5fbec/NonNormality/AntiHolonomy.lean#L219-L230),
  `antiParallelSectionsEquivTwistedHolonomyFixed`.

For the underlying real connection quadratic form see A. S. Bandeira, A. Singer
and D. A. Spielman, [*A Cheeger Inequality for the Graph Connection Laplacian*](https://cs-www.cs.yale.edu/homes/spielman/PAPERS/87533.pdf),
SIAM J. Matrix Anal. Appl. 34 (2013), display preceding (1.4). On Hermitian matrices
both Tᵢⱼ and −Tᵢⱼ act orthogonally for the real Frobenius pairing. This reference
supplies context for the edge sum. The block identities and parity calculation
are derived above.
