# Roadmap: finite graph connection energies

**Summary.** A finite graph carries a Hermitian matrix at each vertex and unitary links. Assemble those links into a skew-Hermitian block matrix by choosing one orientation of each edge. For its sum with the diagonal vertex field, identify two Frobenius energies with the two signs of the graph connection energy. Characterize their zero sets using holonomy.

## Conventions

On a chosen edge from j to i use the unitary Uᵢⱼ. The skew assembly puts Aᵢⱼ = Uᵢⱼ, Aⱼᵢ = −Uᵢⱼ*, and zero on all other blocks, including the diagonal. The induced connection sends X to AᵢⱼXAᵢⱼ*. Its reverse is the inverse map because conjugation ignores the central minus sign. The raw skew blocks have AⱼᵢAᵢⱼ = −I.

## Layer 1. Compute the two energies

Let D be block diagonal with Hermitian entries Dᵢ and put H = D + A. Define E₋ and E₊ by summing the squared Frobenius norms of the difference and sum between Dᵢ and the transported Dⱼ. Prove that reversing an edge leaves either summand invariant.

1. Factor HH* − H*H = 2(AD − DA) and H² − (H*)² = 2(DA + AD).
2. Identify each supported block and use unitary invariance of the Frobenius norm. Summing the squared blocks counts each undirected edge twice. The resulting scaled squared norms are E₋ and E₊, with scale 1/8.
3. Apply the parallelogram law on each edge and count incidences to obtain the budget 2 times the sum of each degree times the squared Frobenius norm of that vertex field.
4. Deduce parallel and anti-parallel criteria for H normal and H² Hermitian, respectively.

For one scalar edge with D = diag(2,3) and skew entries +1 and −1, the energies are 1 and 25. For an edgeless graph both energies are zero.

## Layer 2. Characterize the kernels

For a connected graph with chosen base vertex, multiply the induced links along walks. Prove that evaluation at the base vertex identifies parallel Hermitian fields with common fixed points of the based loop transports. Construct its inverse by transport along a path and prove path independence. For the anti-parallel kernel, weight transport along each path by minus one to the power of its length. On a bipartite graph, changing the sign of the field on one side exchanges the energies and identifies the kernels.

## Suppliers and scope

Reuse Mathlib graph walks and scalar adjacency, Tau Ceti’s matrix trace pairing and unitary invariance in Analysis.Matrix.Frobenius, and the scalar Laplacian and signless form in [Graph spectra](../GraphSpectra/README.md). The checked prototype proves the two star-ring expansions, skew reversal, and the edge and finite-sum budgets. The graph-indexed assembly, block Frobenius bookkeeping, incidence count, and holonomy interfaces are remaining milestones with proof routes in the companion.

The twisted Bass extension belongs to the adjacent [Ihara zeta roadmap](../IharaZetaFunction/README.md). Its vector links must satisfy inverse reversal. Projector and arithmetic applications remain follow-up examples.

## Sources

- Jeromie Beasley, [*Non-Normality Is Connection Energy*, v15](https://zenodo.org/records/23787997), §§1–3 and Appendix B.
- [Lean companion](https://github.com/dicipler-pixel/nonnormality-connection-energy-lean), especially NonNormality/Opposite.lean.
