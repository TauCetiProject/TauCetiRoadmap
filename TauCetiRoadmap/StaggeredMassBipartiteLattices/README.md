# Roadmap: Staggered mass on bipartite lattices: the path and the open cube

**Summary.** On a finite graph `G` with a proper two-colouring, let `S` be the diagonal matrix of signs `±1` of the colouring and `A_G` the adjacency matrix. For a real mass `m` and hopping `t`, the staggered (Kogut–Susskind) Hamiltonian is `m S − t A_G`. Since `S` anticommutes with `A_G` and squares to `1`, `(m S − t A_G)² = m² + t² A_G²`, so every eigenvalue `E` satisfies `|m| ≤ |E|`: the open interval `(−|m|, |m|)` carries no spectrum. The roadmap proves this once for every properly two-coloured graph and then applies it to two lattices at their parity colourings. The first is the open path `P_N`, where for odd `N` the bound is attained by the eigenvalue `m`. The second is the open cube `P_N □ P_N □ P_N`, whose product sine eigenvectors it also builds; at `N = 4` the fundamental mode of the cube has eigenvalue `3φ`, with `φ` the golden ratio. Physically `m = y v` for a Yukawa coupling `y` to a scalar field with vacuum expectation value `v`; this reading plays no part in the statements, where `m` is an arbitrary real.

The roadmap builds on `GraphSpectra`: its sign conjugation of the Laplacian (§1.1) gives the anticommutation, and its path-graph spectrum, already in Tau Ceti (`pathSinVec`, `adjMatrix_pathGraph_mulVec_pathSinVec`), gives the eigenvectors of the path and, through Cartesian products, of the cube. `TightBindingAlphaModel` uses the bound for the staggered path in its closing chain.

Layer 1 proves the bound for a properly two-coloured graph and its instance on the path. Layer 2 builds the open cube and its product eigenvectors. Layer 3 applies Layer 1 to the cube. Every object is a finite matrix: no continuum limit is taken.

## Conventions

- **Colouring sign.** For a finite simple graph `G` with a proper colouring `c : G.Coloring Bool` and a ring `R`, `coloringSign R c = Matrix.diagonal (fun x => if c x then -1 else 1)`, the sign matrix of `GraphSpectra` §1.1. The anticommutation (§1.1) holds over any `NonAssocRing`; `ℝ` enters with the bound of §1.2.
- **The path.** `SimpleGraph.pathGraph N` is Mathlib's `N`-vertex path graph and `(SimpleGraph.pathGraph N).adjMatrix ℝ` its real adjacency matrix. `TauCeti.pathSinVec N j x = Real.sin (Real.pi * j / (N + 1) * (x + 1))`. `pathSublattice N = Matrix.diagonal (fun x => (-1) ^ (x : ℕ))` and `staggeredPathHamiltonian t m N = m • pathSublattice N - t • (SimpleGraph.pathGraph N).adjMatrix ℝ`.
- **The open cube.** `openCubeGraph N = (P_N □ P_N) □ P_N` on `(Fin N × Fin N) × Fin N` (`SimpleGraph.boxProd`), `openCubeAdj N = (openCubeGraph N).adjMatrix ℝ` is its real adjacency matrix, with Tau Ceti's decidability instance for `□` (`SimpleGraph.instDecidableRelBoxProd`), `cubeSinVec N i j k x = pathSinVec N i x₁ * pathSinVec N j x₂ * pathSinVec N k x₃`, `cubeSublattice N = Matrix.diagonal (fun x => (-1) ^ (x₁ + x₂ + x₃))` and `staggeredCubeHamiltonian t m N = m • cubeSublattice N - t • openCubeAdj N`.

## Layer 1: The staggered mass on a bipartite graph and on the path

The bound is stated once, for every properly two-coloured finite graph; the path (here) and the open cube (Layer 3) are its instances at their parity colourings.

### 1.1 Sign anticommutation (`coloringSign_mul_adjMatrix`, `pathSublattice_mul_self`, `pathSublattice_mul_adjMatrix`)

From `GraphSpectra` §1.1, `S L S = Q` with `S = coloringSign R c`; since `S D S = D`, this is `S A_G S = −A_G`, that is `coloringSign R c * G.adjMatrix R = -(G.adjMatrix R * coloringSign R c)` over any `NonAssocRing R`. For the path, `pathSublattice N` is the sign matrix of the parity colouring, so `pathSublattice N * A(P_N) = -(A(P_N) * pathSublattice N)` is the instance; `pathSublattice N * pathSublattice N = 1` is a sanity check of the definitions.

*Needs:* `GraphSpectra` §1.1; Mathlib `SimpleGraph.pathGraph_adj`.

*Check:* `pathSublattice N` is the sign matrix of the colouring `x ↦ (x odd)` (with `true ↦ −1`); on `P₂` its entries are `1, −1` on the vertices `0, 1`. Mathlib's `SimpleGraph.pathGraph.bicoloring N` is `true` on the even vertices, so its sign matrix is `−pathSublattice N`; the bound of §1.2 is unaffected, since `m` ranges over all reals.

### 1.2 The gap bound (`coloringSign_sub_adjMatrix_mulVec_dotProduct_self`, `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec`, `abs_le_abs_of_staggeredPathHamiltonian_mulVec`)

From §1.1 and `S² = 1`, `(m S − t A_G)² = m² + t² A_G²`, so `‖(m S − t A_G) v‖² = m² ‖v‖² + t² ‖A_G v‖²`. Hence every eigenvalue `E` of `m • coloringSign ℝ c - t • G.adjMatrix ℝ` satisfies `|m| ≤ |E|`. The bound for `staggeredPathHamiltonian t m N` is the instance at the parity colouring of `P_N`.

*Needs:* §1.1; Mathlib `SimpleGraph.transpose_adjMatrix`, `dotProduct_self_eq_zero`.

*Check:* at `t = 0` the Hamiltonian is `m S`, every eigenvalue of which is `m` or `−m`, so the bound is an equality for every eigenvector; at `m = 0` it reads `0 ≤ |E|`.

### 1.3 The bound is attained for odd `N` (`exists_staggeredPathHamiltonian_mulVec_eq_smul`)

For odd `N`, `pathSinVec N ((N + 1) / 2)` has eigenvalue `2 cos(π / 2) = 0` under `A(P_N)` and vanishes on the odd vertices, so it is fixed by `pathSublattice N` and is an eigenvector of `staggeredPathHamiltonian t m N` with eigenvalue `m`. Prove that `m` is an eigenvalue: `∃ v ≠ 0, staggeredPathHamiltonian t m N *ᵥ v = m • v`; the bound `|E| = |m|` of §1.2 is attained by it. Only `m` is attained: `−m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`, so the spectrum-free interval around `0` is wider than `2 |m|` (at `N = 3`, `t = m = 1` it is `(−√3, 1)`).
*Source:* J. Kogut and L. Susskind, *Hamiltonian formulation of Wilson's lattice gauge theories*, Phys. Rev. D 11 (1975), 395–408, §II (*Fermion fields on a lattice*, pp. 396–397), eq. (2.3b), with the mass term `m (−1)^r` on even and odd sites; restated with the sign `(−1)^s`, `s = x₁ + x₂ + x₃`, in J. I. Kapusta and C. Gale, *Finite-Temperature Field Theory*, ch. 10, §10.3, eq. (10.35), p. 204; and L. Susskind, *Lattice fermions*, Phys. Rev. D 16 (1977), 3031–3039 (the lattice formulation of staggered fermions), cited for the staggered mass term only; the statement for the open path with odd `N` is the computation above.

*Needs:* §1.2; Tau Ceti `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`.

*Check:* at `N = 2`, `t = 1`, `m = 0` the eigenvalues are `±1`, so no eigenvalue has `|E| = |m| = 0`: oddness is needed.

## Layer 2: The open cube as a Cartesian product of paths

### 2.1 Product eigenvectors (`adjMatrix_boxProd_mulVec`, `openCubeAdj_mulVec_cubeSinVec`)

For finite graphs `G` and `H`, prove that if `G.adjMatrix ℝ *ᵥ u = a • u` and `H.adjMatrix ℝ *ᵥ w = b • w`, then `(G □ H).adjMatrix ℝ *ᵥ (fun x => u x.1 * w x.2) = (a + b) • (fun x => u x.1 * w x.2)`, from `A_{G □ H} = A_G ⊗ I + I ⊗ A_H`. As its instance applied twice with the path eigenvectors, prove `openCubeAdj N *ᵥ cubeSinVec N i j k = (2 cos (π i / (N + 1)) + 2 cos (π j / (N + 1)) + 2 cos (π k / (N + 1))) • cubeSinVec N i j k`.
*Source:* Brouwer–Haemers (2012), §1.4.6 (*Cartesian products*, p. 10): eigenvectors of a Cartesian product are products of one eigenvector from each factor, and the eigenvalues add.

*Needs:* Tau Ceti `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`; Mathlib `SimpleGraph.boxProd_adj`.

### 2.2 The fundamental mode of the cube at `N = 4` (`openCubeAdj_four_mulVec_cubeSinVec_one`)

Prove `openCubeAdj 4 *ᵥ cubeSinVec 4 1 1 1 = (3 φ) • cubeSinVec 4 1 1 1`, a sanity check of the definitions.

*Needs:* §2.1; Mathlib `Real.cos_pi_div_five`.

## Layer 3: The parity sublattice of the open cube and the staggered cube

### 3.1 Parity anticommutation (`cubeSublattice_mul_self`, `cubeSublattice_mul_openCubeAdj`)

`cubeSublattice N` is the sign matrix of the parity colouring of the cube: every edge of the cube changes one coordinate by `1`, so it changes the parity of `x₁ + x₂ + x₃`. Then `cubeSublattice N * openCubeAdj N = -(openCubeAdj N * cubeSublattice N)` is the instance of §1.1, and `cubeSublattice N * cubeSublattice N = 1` is a sanity check of the definitions.
*Source:* Brouwer–Haemers (2012), §1.3.6 (*Bipartite graphs*): the spectrum of a bipartite graph is symmetric with respect to `0`; Proposition 3.4.1 gives the converse.

*Needs:* §1.1, Layer 2.

### 3.2 The bound for the staggered cube (`abs_le_abs_of_staggeredCubeHamiltonian_mulVec`)

Every eigenvalue `E` of `staggeredCubeHamiltonian t m N` satisfies `|m| ≤ |E|`: the instance of §1.2 at the parity colouring of the cube.

*Needs:* §1.2, §3.1.

## Scope and ownership

- This roadmap owns `coloringSign`, `pathSublattice`, `staggeredPathHamiltonian`, `openCubeGraph`, `openCubeAdj`, `cubeSinVec`, `cubeSublattice` and `staggeredCubeHamiltonian`.
- The sign conjugation of the Laplacian is `GraphSpectra` §1.1, and the path-graph spectrum and `pathSinVec` belong to `GraphSpectra` and are already in Tau Ceti.
- The two-factor product eigenvector statement of §2.1 is owned here (`GraphSpectra` 2.6 and `CharacteristicPolynomialsAndStarComplements` Layer 3 leave products to a later roadmap); the multiset spectrum of `G □ H` stays out of scope.
- The chain operators of the open tight-binding chain (position, Hamiltonian, step time) are `OpenTightBindingChain`; this roadmap uses only the adjacency matrices of the path and the cube.

## Exact supplier contracts

### From GraphSpectra

- §1.1 (*Sign conjugation*), used in §1.1.
- §2.6 (the path spectrum, `adjSpectrum_pathGraph`), the source of the path eigenvectors used in §1.3 and §2.1.

### From Tau Ceti

- `signDiagonal_mul_lapMatrix_mul_signDiagonal` (`TauCeti/Combinatorics/SimpleGraph/LapMatrix/Signless/Basic.lean`), used in §1.1.
- `TauCeti.pathSinVec` and `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec` (`TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`), used in §1.3 and §2.1.
- `SimpleGraph.instDecidableRelBoxProd` (`TauCeti/Combinatorics/SimpleGraph/Prod.lean`), used for `openCubeAdj`.

### From Mathlib

- `SimpleGraph.pathGraph_adj`, `SimpleGraph.transpose_adjMatrix`, `dotProduct_self_eq_zero`, `SimpleGraph.boxProd_adj`, `Real.cos_pi_div_five`, used in the *Needs* lines of §§1.1, 1.2, 2.1 and 2.2.

## References

- J. Kogut and L. Susskind, *Hamiltonian formulation of Wilson's lattice gauge theories*, Phys. Rev. D 11 (1975), 395–408, DOI `10.1103/PhysRevD.11.395`, §II, eq. (2.3b).
- L. Susskind, *Lattice fermions*, Phys. Rev. D 16 (1977), 3031–3039, DOI `10.1103/PhysRevD.16.3031`.
- J. I. Kapusta and C. Gale, *Finite-Temperature Field Theory: Principles and Applications*, Cambridge University Press, ch. 10 *Lattice gauge theory*, pp. 195–218, DOI `10.1017/9781009401968.011`, §10.3, eq. (10.35).
- A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), DOI `10.1007/978-1-4614-1939-6`, §1.3.6 (*Bipartite graphs*), §1.4.4 (*The path*, p. 9), §1.4.6 (*Cartesian products*, p. 10), Proposition 3.4.1.
