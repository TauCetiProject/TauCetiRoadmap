module

public import Mathlib
public import TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum

/-!
# Staggered mass on bipartite lattices: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states suggested forms of the roadmap's definitions and headline theorems against
Mathlib and Tau Ceti, with proofs left as `sorry`.
-/

@[expose] public section

namespace TauCetiRoadmap.StaggeredMassBipartiteLattices

open Real Matrix TauCeti

/-! ## Layer 1: The staggered mass on a bipartite graph and on the path -/

section Coloring

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-- The diagonal sign matrix of a proper `2`-colouring `c`, as in `GraphSpectra` §1.1. -/
def coloringSign (c : G.Coloring Bool) : Matrix V V ℝ :=
  Matrix.diagonal fun x => if c x then -1 else 1

/-- `README.md`, `1.1`: the sign matrix of a proper `2`-colouring anticommutes with the
adjacency matrix (from `GraphSpectra` §1.1, `signDiagonal_mul_lapMatrix_mul_signDiagonal`). -/
theorem coloringSign_mul_adjMatrix (c : G.Coloring Bool) :
    coloringSign c * G.adjMatrix ℝ = -(G.adjMatrix ℝ * coloringSign c) := by
  sorry

/-- `README.md`, `1.2`: `‖(m S - t A) v‖² = m² ‖v‖² + t² ‖A v‖²`. -/
theorem coloringSign_sub_adjMatrix_mulVec_dotProduct_self (c : G.Coloring Bool) (t m : ℝ)
    (v : V → ℝ) :
    ((m • coloringSign c - t • G.adjMatrix ℝ) *ᵥ v) ⬝ᵥ
        ((m • coloringSign c - t • G.adjMatrix ℝ) *ᵥ v) =
      m ^ 2 * (v ⬝ᵥ v) + t ^ 2 * ((G.adjMatrix ℝ *ᵥ v) ⬝ᵥ (G.adjMatrix ℝ *ᵥ v)) := by
  sorry

/-- `README.md`, `1.2`: on a properly `2`-coloured graph, every eigenvalue `E` of the
staggered Hamiltonian `m S - t A` satisfies `|m| ≤ |E|`. -/
theorem abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec (c : G.Coloring Bool) {t m E : ℝ}
    {v : V → ℝ} (hv : v ≠ 0) (hE : (m • coloringSign c - t • G.adjMatrix ℝ) *ᵥ v = E • v) :
    |m| ≤ |E| := by
  sorry

end Coloring

/-- The sublattice sign matrix `diagonal ((-1) ^ x)` of the path. -/
noncomputable def pathSublattice (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  Matrix.diagonal fun x => (-1) ^ (x : ℕ)

/-- The open chain with staggered (Kogut–Susskind) mass `m`: `m S - t A(P_N)`. -/
noncomputable def staggeredPathHamiltonian (t m : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  m • pathSublattice N - t • (SimpleGraph.pathGraph N).adjMatrix ℝ

/-- `README.md`, `1.1` (sanity check of the definitions): the sublattice sign squares
to the identity. -/
theorem pathSublattice_mul_self (N : ℕ) : pathSublattice N * pathSublattice N = 1 := by
  sorry

/-- `README.md`, `1.1`: the sublattice sign anticommutes with the path adjacency (the
instance of `coloringSign_mul_adjMatrix` at the parity colouring of `P_N`). -/
theorem pathSublattice_mul_adjMatrix (N : ℕ) :
    pathSublattice N * (SimpleGraph.pathGraph N).adjMatrix ℝ =
      -((SimpleGraph.pathGraph N).adjMatrix ℝ * pathSublattice N) := by
  sorry

/-- `README.md`, `1.2`: every eigenvalue `E` of the staggered path satisfies
`|m| ≤ |E|` (the instance of `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec` at the parity
colouring of `P_N`). -/
theorem abs_le_abs_of_staggeredPathHamiltonian_mulVec {t m E : ℝ} {N : ℕ} {v : Fin N → ℝ}
    (hv : v ≠ 0) (hE : staggeredPathHamiltonian t m N *ᵥ v = E • v) : |m| ≤ |E| := by
  sorry

/-- `README.md`, `1.3`: for odd `N` the bound is attained (by the eigenvalue `m`;
`-m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`). -/
theorem exists_staggeredPathHamiltonian_mulVec_abs_eq {N : ℕ} (hN : Odd N) (t m : ℝ) :
    ∃ (E : ℝ) (v : Fin N → ℝ), v ≠ 0 ∧ staggeredPathHamiltonian t m N *ᵥ v = E • v ∧
      |E| = |m| := by
  sorry

/-! ## Layer 2: The open cube as a Cartesian product of paths -/

/-- The open cube `P_N □ P_N □ P_N` on `(Fin N × Fin N) × Fin N`. -/
abbrev openCubeGraph (N : ℕ) : SimpleGraph ((Fin N × Fin N) × Fin N) :=
  SimpleGraph.boxProd (SimpleGraph.boxProd (SimpleGraph.pathGraph N) (SimpleGraph.pathGraph N))
    (SimpleGraph.pathGraph N)

/-- The real adjacency matrix of the open cube. -/
noncomputable def openCubeAdj (N : ℕ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℝ :=
  letI := Classical.decRel (openCubeGraph N).Adj
  (openCubeGraph N).adjMatrix ℝ

/-- The product sine vector `x ↦ pathSinVec N i x₁ · pathSinVec N j x₂ · pathSinVec N k x₃`. -/
noncomputable def cubeSinVec (N i j k : ℕ) (x : (Fin N × Fin N) × Fin N) : ℝ :=
  pathSinVec N i x.1.1 * pathSinVec N j x.1.2 * pathSinVec N k x.2

/-- `README.md`, `2.1`: product sine vectors are eigenvectors of the open cube, with
eigenvalue the sum of the three path eigenvalues. -/
theorem openCubeAdj_mulVec_cubeSinVec (N i j k : ℕ) :
    openCubeAdj N *ᵥ cubeSinVec N i j k =
      (2 * Real.cos (Real.pi * i / (N + 1)) + 2 * Real.cos (Real.pi * j / (N + 1)) +
        2 * Real.cos (Real.pi * k / (N + 1))) • cubeSinVec N i j k := by
  sorry

/-- `README.md`, `2.2` (sanity check of the definitions): at `N = 4` the fundamental
mode of the cube has eigenvalue `3 φ`. -/
theorem openCubeAdj_four_mulVec_cubeSinVec_one :
    openCubeAdj 4 *ᵥ cubeSinVec 4 1 1 1 = (3 * Real.goldenRatio) • cubeSinVec 4 1 1 1 := by
  sorry

/-! ## Layer 3: The parity sublattice of the open cube and the staggered cube -/

/-- The sublattice sign `(-1) ^ (x₁ + x₂ + x₃)` of the open cube. -/
noncomputable def cubeSublattice (N : ℕ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℝ :=
  Matrix.diagonal fun x => (-1) ^ ((x.1.1 : ℕ) + x.1.2 + x.2)

/-- The open cube with staggered mass `m`: `m S - t A(P_N □ P_N □ P_N)`. -/
noncomputable def staggeredCubeHamiltonian (t m : ℝ) (N : ℕ) :
    Matrix ((Fin N × Fin N) × Fin N) ((Fin N × Fin N) × Fin N) ℝ :=
  m • cubeSublattice N - t • openCubeAdj N

/-- `README.md`, `3.1` (sanity check of the definitions): the cube sublattice sign
squares to the identity. -/
theorem cubeSublattice_mul_self (N : ℕ) : cubeSublattice N * cubeSublattice N = 1 := by
  sorry

/-- `README.md`, `3.1`: every edge of the cube changes the parity of `x₁ + x₂ + x₃`, so
the sublattice sign anticommutes with the cube adjacency (the instance of
`coloringSign_mul_adjMatrix` at the parity colouring of the cube). -/
theorem cubeSublattice_mul_openCubeAdj (N : ℕ) :
    cubeSublattice N * openCubeAdj N = -(openCubeAdj N * cubeSublattice N) := by
  sorry

/-- `README.md`, `3.2`: every eigenvalue `E` of the staggered cube satisfies
`|m| ≤ |E|` (the instance of `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec` at the parity
colouring of the cube). -/
theorem abs_le_abs_of_staggeredCubeHamiltonian_mulVec {t m E : ℝ} {N : ℕ}
    {v : (Fin N × Fin N) × Fin N → ℝ} (hv : v ≠ 0)
    (hE : staggeredCubeHamiltonian t m N *ᵥ v = E • v) : |m| ≤ |E| := by
  sorry

end TauCetiRoadmap.StaggeredMassBipartiteLattices
