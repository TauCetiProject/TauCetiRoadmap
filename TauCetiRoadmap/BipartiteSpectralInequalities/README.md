# Roadmap: spectral inequalities from the colour sign of a bipartite graph

**Summary.** A proper 2-colouring of a finite graph `G` gives a diagonal matrix `S` with entry `1`
on one colour class and `−1` on the other. It is an involution, `S² = 1`, and it anticommutes with
the adjacency matrix, `S A = −A S`, because every edge joins the two classes. This roadmap studies
the one-parameter deformations `a S + b A` of the adjacency matrix by the colour sign, for real
`a` and `b`. Since `S` and `A` anticommute, `(a S + b A)² = a² + b² A²`, and the spectrum of
`a S + b A` is controlled by that of `A`.

The headline theorems are these.

- *The squared spectrum.* The squares of the eigenvalues of `a S + b A` are exactly the numbers
  `a² + b² λ²`, with `λ` an eigenvalue of `A`.
- *The pairing.* If `(a S + b A) v = μ v`, then `w = (μ S − a) v` satisfies
  `(a S + b A) w = −μ w`, and `v ↦ w` is invertible when `μ² ≠ a²`. So, away from `±a`, the
  eigenvalues `μ` and `−μ` have the same multiplicity. At `a = 0` this is the classical symmetry
  of the spectrum of a bipartite graph: `w = μ S v` is, up to a scalar, the vector `(u, −v)` of
  Brouwer–Haemers §1.3.6.
- *The inequalities.* Every eigenvalue `μ` of `a S + b A` satisfies `a² ≤ μ²`, and
  `μ² ≤ a² + b² r²` whenever `r` bounds the absolute values of the adjacency eigenvalues. Equality
  `μ² = a²` occurs for some eigenvalue exactly when `b = 0` (on a nonempty graph) or `0` is an
  adjacency eigenvalue.
- *Paths and box products.* On the path `Pₙ` with its standard 2-colouring the least square is
  `a²` for odd `n` and `a² + 4 b² sin² (π / (2 (n + 1)))` for even `n ≥ 2`. The product colouring
  of a box product has the Kronecker product of the colour signs as its colour sign, and the
  eigenvalue `0` passes from the two factors to the product, so the least square is `a²` on any
  box product of paths with an odd number of vertices.

The roadmap is an extension of PeriodicNonnegativeMatrices §3.3, the symmetric spectrum of a
bipartite graph, whose route conjugates `A` by a diagonal sign matrix: here that sign matrix is an
explicit object attached to the colouring, and its anticommutation with `A` is used for the
deformations `a S + b A`, of which §3.3 is the case `a = 0`. It uses GraphSpectra §2.6 for the
spectrum of the path, and two Tau Ceti lemmas: the anticommutation of a diagonal sign matrix with
the adjacency matrix, and the adjacency matrix of a box product as a Kronecker sum.

Layer 1 defines the colour sign and proves the algebraic identities. Layer 2 derives the spectrum
of `a S + b A` and the inequalities. Layer 3 computes the path and the box products.

## Conventions

- **Graphs.** `G : SimpleGraph V` with `[Fintype V] [DecidableEq V] [DecidableRel G.Adj]`; its
  adjacency matrix is Mathlib's `G.adjMatrix R`. A proper 2-colouring is Mathlib's
  `c : G.Coloring Bool`.
- **The colour sign.** `signMatrix c R = Matrix.diagonal (fun v => if c v then 1 else -1)`: the
  entry is `1` at a vertex of colour `true` and `−1` at a vertex of colour `false`. Swapping the
  colours replaces `S` by `−S`. Every statement is made for a given colouring; nothing quotients by
  the choice.
- **The deformation.** For scalars `a b : R`, the matrix `a • signMatrix c R + b • G.adjMatrix R`
  is written `a S + b A` in prose. Spectral statements are over `ℝ` and use Mathlib's
  `spectrum ℝ`; multiplicities are root multiplicities of `Matrix.charpoly`.
- **Paths.** `Pₙ` is Mathlib's `SimpleGraph.pathGraph n` on `Fin n` with its 2-colouring
  `SimpleGraph.pathGraph.bicoloring n`, which gives vertex `i` the colour `true` exactly when `i`
  is even.
- **Box products.** `G □ H` is Mathlib's `SimpleGraph.boxProd`, on `V × W`.

## Layer 1: The colour sign

### 1.1 The colour sign and its anticommutation

Define `signMatrix c R` for `[Zero R] [One R] [Neg R]`, with the API: `signMatrix_apply`,
`isSymm_signMatrix`, `signMatrix_mulVec` (`(S *ᵥ x) v = ±x v` by colour), and, over a ring,
`signMatrix_mul_self` (`S * S = 1`), `signMatrix_mul_adjMatrix` (`S * A = −(A * S)`) and
`signMatrix_mul_adjMatrix_mul_signMatrix` (`S * A * S = −A`). Swapping the colours negates the
colour sign: `signMatrix_of_forall_eq_not` (if `c' v = !(c v)` for every `v`, then
`signMatrix c' R = −signMatrix c R`).

Route: `S * S = 1` is entrywise, since `(±1)² = 1`. The anticommutation is Tau Ceti's
`SimpleGraph.diagonal_mul_adjMatrix_eq_neg_adjMatrix_mul_diagonal` with the diagonal of signs,
whose hypothesis (adjacent vertices carry opposite diagonal entries) is `c.valid`.

**Checks.**
- `K₂` with `c 0 = true`, `c 1 = false`: `S = diag(1, −1)`, `S A = [[0, 1], [−1, 0]] = −A S`.
- The colouring is needed, not an arbitrary map to `Bool`: on `K₂` the constant map gives `S = 1`,
  and `S A = A ≠ −A S`.

*Needs:* Mathlib `SimpleGraph.Coloring`, `SimpleGraph.Coloring.valid`, `SimpleGraph.adjMatrix`,
`Matrix.diagonal`; Tau Ceti `SimpleGraph.diagonal_mul_adjMatrix_eq_neg_adjMatrix_mul_diagonal`.

### 1.2 Squares of anticommuting sums

Prove `add_mul_self_of_mul_add_mul_eq_zero`: in a non-unital, non-associative ring, if
`x * y + y * x = 0` then `(x + y) * (x + y) = x * x + y * y`. Then prove
`smul_signMatrix_add_smul_adjMatrix_mul_self`: over a commutative ring,
`(a S + b A)(a S + b A) = a² • 1 + b² • (A * A)`.

Route: expand the product; the cross terms `a b (S A + A S)` vanish by 1.1, and `S * S = 1`.

**Checks.**
- The anticommutation hypothesis is needed: in `ℤ` with `x = y = 1` the left side is `4` and the
  right side `2`.
- Commutativity of the scalars is needed: over `Matrix (Fin 2) (Fin 2) ℤ` as coefficient ring,
  with `a = E₁₂`, `b = E₂₁` and `G = K₂`, the cross term is `(b a − a b) • (S A) ≠ 0`.

*Needs:* §1.1.

## Layer 2: The spectrum of `a S + b A`

### 2.1 The squared spectrum

Prove `sq_image_spectrum`: for real `a`, `b`, the image of `spectrum ℝ (a S + b A)` under
`μ ↦ μ²` is the image of `spectrum ℝ A` under `λ ↦ a² + b² λ²`.

Route: `H = a S + b A` is real symmetric, so by the spectral theorem
(`Matrix.IsHermitian.spectrum_real_eq_range_eigenvalues`) its real spectrum is the range of its
eigenvalues, and those of `H * H` are their squares, with the same eigenvectors. By §1.2,
`H * H = a² • 1 + b² • (A * A)`, whose eigenvalues, on the eigenvectors of `A`, are `a² + b² λ²`.

**Checks.**
- `K₂`: `A` has eigenvalues `±1`, and `a S + b A = [[a, b], [b, −a]]` has eigenvalues
  `±√(a² + b²)`.
- On the empty vertex type both images are empty.
- Squares are needed: on the path with three vertices the spectrum of `a S + b A` is
  `a, ±√(a² + 2 b²)` (§3.1), which for `a ≠ 0`, `b ≠ 0` is not symmetric about `0`, so it is not the
  set of the numbers `±√(a² + b² λ²)`.

*Needs:* §1.2; Mathlib `Matrix.IsHermitian.spectrum_real_eq_range_eigenvalues`,
`Matrix.IsHermitian.mulVec_eigenvectorBasis`, `SimpleGraph.isSymm_adjMatrix`.

### 2.2 The pairing of `μ` and `−μ`

Prove `mulVec_pair_eq_neg_smul`: over a commutative ring, if `(a S + b A) *ᵥ v = μ • v` then
`(a S + b A) *ᵥ ((μ S − a) *ᵥ v) = −μ • ((μ S − a) *ᵥ v)`. Then prove `rootMultiplicity_neg`:
over `ℝ`, if `μ² ≠ a²` then `−μ` and `μ` have the same root multiplicity in the characteristic
polynomial of `a S + b A`.

Route: write `b A v = μ v − a S v`. Then `b μ A S v = −μ S (b A v) = −μ² S v + a μ v` by §1.1,
and `−a b A v = −a μ v + a² S v`; adding, `(a S + b A)(μ S − a) v = −μ (μ S − a) v`. The matrices
`μ S − a` and `μ S + a` commute and their product is `(μ² − a²) • 1` by §1.1, so `μ S − a` is
invertible when `μ² ≠ a²`, and it maps the `μ`-eigenspace injectively into the `−μ`-eigenspace,
and the `−μ`-eigenspace into the `μ`-eigenspace in the same way. For a real symmetric matrix the
root multiplicity of an eigenvalue is the dimension of its eigenspace.

**Checks.**
- At `a = 0` the map is `v ↦ μ S v`, and `rootMultiplicity_neg` is the forward direction of
  PeriodicNonnegativeMatrices §3.3 (`SimpleGraph.isBipartite_iff_rootMultiplicity_neg`) for the
  eigenvalues `μ ≠ 0`.
- The hypothesis `μ² ≠ a²` is needed: on the path with three vertices, `a S + b A` has the
  eigenvalue `a` and not `−a` when `a ≠ 0` and `b ≠ 0` (§3.1).

*Needs:* §1.1; Mathlib `Matrix.charpoly`, `Polynomial.rootMultiplicity`,
`Matrix.IsHermitian.roots_charpoly_eq_eigenvalues`.

### 2.3 The inequalities

Prove `sq_le_sq_of_mem_spectrum` (`a² ≤ μ²` for every `μ` in the real spectrum of `a S + b A`),
`sq_le_of_mem_spectrum` (if `|λ| ≤ r` for every `λ` in the real spectrum of `A`, then
`μ² ≤ a² + b² r²`) and `exists_sq_eq_sq_iff`: some `μ` in the real spectrum of `a S + b A` has
`μ² = a²` if and only if `b = 0` and `V` is nonempty, or `0` is in the real spectrum of `A`.

Route: all three read off §2.1, since `a² + b² λ²` is at least `a²`, at most `a² + b² r²` when
`|λ| ≤ r`, and equal to `a²` exactly when `b = 0` or `λ = 0`.

**Checks.**
- `K₂`: the least square is `a² + b²`, and `0` is not an adjacency eigenvalue.
- On the empty vertex type no `μ` exists, and the right side of `exists_sq_eq_sq_iff` is false:
  this is why `b = 0` comes with `Nonempty V`.

*Needs:* §2.1.

## Layer 3: Paths and box products

### 3.1 Paths

Prove `isLeast_sq_pathGraph_of_odd`: for odd `n`, the least element of the squared real spectrum
of `a S + b A(Pₙ)`, with `S` the colour sign of `pathGraph.bicoloring n`, is `a²`. Prove
`isLeast_sq_pathGraph_of_even`: for even `n ≥ 2` it is `a² + 4 b² sin² (π / (2 (n + 1)))`.
Also prove `mem_spectrum_pathGraph_of_odd`: for odd `n`, `a` itself is an eigenvalue, with the
eigenvector `x ↦ sin (π (x + 1) / 2)`, which `A(Pₙ)` sends to `0` and which is supported on the
even vertices, of colour `true`.

Route: the adjacency eigenvalues of `Pₙ` are `2 cos (π j / (n + 1))`, `j = 1, …, n`
(GraphSpectra §2.6, Tau Ceti's `SimpleGraph.adjSpectrum_pathGraph`; Brouwer–Haemers §1.4.4).
Their least absolute value is `0` for odd `n`, at `j = (n + 1) / 2`, and
`2 cos (π n / (2 (n + 1))) = 2 sin (π / (2 (n + 1)))` for even `n`, at `j = n / 2`. Then §2.1.

**Checks.**
- `n = 1`: `A = 0` and `a S + b A = (a)`; the least square is `a²`.
- `n = 2`: `a S + b A = [[a, b], [b, −a]]`, eigenvalues `±√(a² + b²)`; and
  `4 sin² (π / 6) = 1`.
- `n = 3`: the eigenvalues are `a` and `±√(a² + 2 b²)`; `−a` is not one when `a ≠ 0` and
  `b ≠ 0`.

*Needs:* §2.1, §2.3; GraphSpectra §2.6; Mathlib `SimpleGraph.pathGraph.bicoloring`.

### 3.2 Box products

Define the product colouring `boxProdColoring c d : (G □ H).Coloring Bool`, giving `(v, w)` the
colour `true` exactly when `c v = d w`. Prove `signMatrix_boxProdColoring`: its colour sign is the
Kronecker product `signMatrix c R ⊗ₖ signMatrix d R`. Prove
`zero_mem_spectrum_adjMatrix_boxProd`: if `0` is in the real spectrum of both `A(G)` and `A(H)`,
it is in that of `A(G □ H)`. Conclude `isLeast_sq_boxProd_pathGraph_of_odd`: on `Pₙ □ Pₘ` with
`n`, `m` odd and the product colouring, the least square of the spectrum of `a S + b A` is `a²`,
and in the same way for any finite iterated box product of paths with an odd number of vertices,
such as the open cube `Pₙ □ Pₙ □ Pₙ`.

Route: the product colouring is proper since an edge of `G □ H` changes exactly one coordinate
along an edge of a factor, which changes that factor's colour and so whether the two colours
agree; its sign at `(v, w)` is the product of the signs at `v` and at `w`. For the kernel, Tau
Ceti's `SimpleGraph.adjMatrix_boxProd` writes `A(G □ H)` as `A(G) ⊗ₖ 1 + 1 ⊗ₖ A(H)`, so `x ⊗ y`
is sent to `0` when `x` and `y` are; then §2.3 and §3.1.

**Checks.**
- `P₂ □ P₂` is the 4-cycle; the product colouring is proper, and its colour sign is
  `diag(1, −1, −1, 1)` in the order `(0,0), (0,1), (1,0), (1,1)`.
- The product of colours by `xor` would give the colour sign `−(S_c ⊗ₖ S_d)`; the convention of
  agreement is the one with the Kronecker product.
- One factor with the eigenvalue `0` is not enough: `P₁` has it, but `P₂ □ P₁` is isomorphic to
  `P₂`, with eigenvalues `±1`. The converse fails: `P₂ □ P₂` has the eigenvalues `2, 0, 0, −2`,
  while `P₂` does not have `0`.

*Needs:* §1.1, §2.3, §3.1; Mathlib `SimpleGraph.boxProd`, `Matrix.kronecker`; Tau Ceti
`SimpleGraph.adjMatrix_boxProd`.

## Scope and ownership

This roadmap owns: the colour sign of a 2-colouring and its algebraic API; the square of
anticommuting sums and of `a S + b A`; the squared spectrum of `a S + b A`, the pairing of `μ` and
`−μ` away from `±a`, and the lower bound, upper bound and equality case for its eigenvalues; the
least square on paths; the product colouring of a box product, its colour sign, and the
propagation of the eigenvalue `0`.

Already in the libraries and therefore not targets:

- Tau Ceti's symmetric spectrum of a bipartite graph
  (`SimpleGraph.isBipartite_iff_rootMultiplicity_neg`, PeriodicNonnegativeMatrices §3.3) and its
  smallest eigenvalue of a connected graph (`SimpleGraph.isBipartite_iff_neg_mem_spectrum`,
  PeriodicNonnegativeMatrices §3.2).
- Tau Ceti's spectrum of the path (`SimpleGraph.adjSpectrum_pathGraph`, GraphSpectra §2.6) and its
  adjacency matrix of a box product (`SimpleGraph.adjMatrix_boxProd`).

Left to other roadmaps:

- PeriodicNonnegativeMatrices owns the period, the peripheral spectrum and the three
  characterizations of bipartite graphs of its Layer 3. This roadmap uses none of them as a need;
  §2.2 contains the forward direction of §3.3 for nonzero eigenvalues as its case `a = 0`.
- GraphSpectra lists the spectrum of a box product as sums of eigenvalues, in multiset form, as
  outside its scope; this roadmap uses only the propagation of the eigenvalue `0` in §3.2, which
  needs no multiset spectrum, and does not state the general case either.
- SpectralGraphBounds §1.2 bounds the adjacency eigenvalues by degrees; §2.3 takes any bound `r`
  as a hypothesis and does not depend on it.

Outside the scope: signed graphs with arbitrary edge signs; colour signs of colourings with more
than two colours; Hermitian or complex weights; the Laplacian and signless Laplacian.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/SimpleGraph/Coloring.lean`: `SimpleGraph.Coloring` (a homomorphism to
  `⊤ : SimpleGraph α`), `SimpleGraph.Coloring.mk`, `SimpleGraph.Coloring.valid` (adjacent vertices
  have different colours). `Mathlib/Combinatorics/SimpleGraph/Coloring/Constructions.lean`:
  `SimpleGraph.pathGraph.bicoloring` (vertex `i` has colour `true` iff `i % 2 = 0`).
- `Mathlib/Combinatorics/SimpleGraph/AdjMatrix.lean`: `SimpleGraph.adjMatrix`,
  `SimpleGraph.isSymm_adjMatrix`. `Mathlib/Combinatorics/SimpleGraph/Prod.lean`:
  `SimpleGraph.boxProd`, `SimpleGraph.boxProd_adj`.
- `Mathlib/LinearAlgebra/Matrix/Kronecker.lean`: `Matrix.kronecker`, `Matrix.mul_kronecker_mul`.
- `Mathlib/Analysis/Matrix/Spectrum.lean`: `Matrix.IsHermitian.eigenvalues`,
  `Matrix.IsHermitian.mulVec_eigenvectorBasis`,
  `Matrix.IsHermitian.spectrum_real_eq_range_eigenvalues`,
  `Matrix.IsHermitian.roots_charpoly_eq_eigenvalues`.
- Basic Mathlib: `Matrix.diagonal`, `Matrix.charpoly`, `Polynomial.rootMultiplicity`, `spectrum`,
  `Real.sin`, `Real.cos`.

### From Tau Ceti

- `TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Basic.lean`:
  `SimpleGraph.diagonal_mul_adjMatrix_eq_neg_adjMatrix_mul_diagonal` (a diagonal matrix whose
  entries are opposite at adjacent vertices anticommutes with the adjacency matrix).
- `TauCeti/Combinatorics/SimpleGraph/AdjMatrix/BoxProd.lean`: `SimpleGraph.adjMatrix_boxProd`
  (`A(G □ H) = A(G) ⊗ₖ 1 + 1 ⊗ₖ A(H)`).
- `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`:
  `SimpleGraph.adjSpectrum_pathGraph` (the multiset `2 cos (π (j + 1) / (n + 1))`, `j < n`).

### From GraphSpectra

- §2.6, the spectrum of the path.

## References

- Andries E. Brouwer and Willem H. Haemers, *Spectra of Graphs*, the authors' text on the first
  author's page (`homepages.cwi.nl/~aeb/math/ipm/ipm.pdf`, file of 4 May 2025), published as a book
  by Springer in the series Universitext. Locators are to the numbered sections and printed page
  numbers of that file: §1.3.6, p. 16 (the bipartite adjacency matrix `[[0, B], [Bᵀ, 0]]` and the
  eigenvector `(u, −v)` for `−θ`); §1.4.4, p. 18 (the spectrum `2 cos (π j / (n + 1))` of the
  path); §4.9, p. 83 (the positive eigenvalues of `[[0, N], [Nᵀ, 0]]` are the singular values of
  `N`).
