import Mathlib

/-!
# Weisfeiler–Leman and fractional isomorphism: suggested statements

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, every numbered target of the README, together with the definitions the
statements need.

Conventions (README, Conventions): graphs are finite simple graphs, `G` on `V` and `H` on `W`; a
fractional isomorphism is a real matrix `X : Matrix V W ℝ` with nonnegative entries and all row
and column sums `1` such that `A_G X = X A_H`; colour
refinement is expressed by the relation `RefinementIndist G H k v w` (the depth-`k` refinement
colours of `v` in `G` and of `w` in `H` agree); homomorphisms are counted with `Nat.card`.

The definitions of other roadmaps that the statements need are verbatim local copies, each in a
section labelled with its owner and section: the sorted adjacency eigenvalues and the largest
eigenvalue of SpectralGraphBounds 1.1, and the eigenspaces, the all-ones vector and main
eigenvalues of GraphSpectra 3.9. Library results used in the routes, such as Mathlib's
`SimpleGraph.adjMatrix_pow_apply_eq_card_walk` and Tau Ceti's
`SimpleGraph.card_injective_hom_eq_labelledCopyCount`, are cited in the README, not restated.
-/

noncomputable section

open Finset Matrix

namespace TauCetiRoadmap.WeisfeilerLemanAndFractionalIsomorphism

/-! ## Local copy: SpectralGraphBounds, 1.1 -/

namespace SpectralGraphBounds

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- 1.1 The adjacency eigenvalues of `G`, with multiplicity, in nonincreasing order: index `0`
carries the largest one. -/
def adjEigenvalues (G : SimpleGraph V) [DecidableRel G.Adj] : Fin (Fintype.card V) → ℝ :=
  (G.isHermitian_adjMatrix ℝ).eigenvalues₀

/-- 1.1 The largest adjacency eigenvalue `λ₁` of a graph on a nonempty vertex type. -/
def largestEigenvalue [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj] : ℝ :=
  adjEigenvalues G ⟨0, Fintype.card_pos⟩

end SpectralGraphBounds

/-! ## Local copy: GraphSpectra, 3.9 -/

namespace GraphSpectra

open TauCetiRoadmap.WeisfeilerLemanAndFractionalIsomorphism.GraphSpectra

namespace SimpleGraph

variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
  (G : _root_.SimpleGraph V) [DecidableRel G.Adj] (H : _root_.SimpleGraph W) [DecidableRel H.Adj]

/-- The eigenspace of `A` for `θ`, in Euclidean space. (README 3.9) -/
def adjEigenspace (θ : ℝ) : Submodule ℝ (EuclideanSpace ℝ V) :=
  Module.End.eigenspace (toEuclideanLin (G.adjMatrix ℝ)) θ

/-- The all-ones vector of Euclidean space. (README 3.9) -/
def onesVec : EuclideanSpace ℝ V := WithLp.toLp 2 fun _ ↦ 1

/-- `θ` is a **main eigenvalue** when its eigenspace is not orthogonal to `𝟙`. (README 3.9) -/
def IsMainEigenvalue (θ : ℝ) : Prop :=
  ∃ v ∈ G.adjEigenspace θ, inner ℝ v onesVec ≠ (0 : ℝ)

end SimpleGraph

end GraphSpectra

/-! ## Layer 1: fractional isomorphism and colour refinement -/

section Layer1

variable {V W : Type*} [Fintype V] [Fintype W]

/-- 1.0 `G` on `V` and `H` on `W` are **fractionally isomorphic** when some real `V × W` matrix
`X` with nonnegative entries and all row and column sums `1` satisfies `A_G X = X A_H`. -/
def FractionallyIsomorphic (G : SimpleGraph V) (H : SimpleGraph W) [DecidableRel G.Adj]
    [DecidableRel H.Adj] : Prop :=
  ∃ X : Matrix V W ℝ, (∀ i j, 0 ≤ X i j) ∧ X *ᵥ 1 = 1 ∧ 1 ᵥ* X = 1 ∧
    G.adjMatrix ℝ * X = X * H.adjMatrix ℝ

/-- 1.0 Colourings `χ` of `G` and `ψ` of `H` form a **common equitable colouring** when every
colour has as many vertices under `χ` as under `ψ`, and a vertex `v` of `G` and a vertex `w` of
`H` of the same colour have, for every colour `c`, equally many neighbours of colour `c`. -/
def IsCommonEquitableColouring (G : SimpleGraph V) (H : SimpleGraph W) [DecidableRel G.Adj]
    [DecidableRel H.Adj] (χ : V → ℕ) (ψ : W → ℕ) : Prop :=
  (∀ c, #{v | χ v = c} = #{v | ψ v = c}) ∧
    ∀ v w, χ v = ψ w → ∀ c, #{u | G.Adj v u ∧ χ u = c} = #{u | H.Adj w u ∧ ψ u = c}

/-- 1.0 **Colour refinement, round by round.** `RefinementIndist G H k v w` says that `k` rounds
of colour refinement (from the constant colouring) give the vertex `v` of `G` and the vertex `w`
of `H` the same colour: always for `k = 0`, and for `k + 1` when some bijection between their
neighbourhoods pairs vertices that agree after `k` rounds. -/
def RefinementIndist {V W : Type*} (G : SimpleGraph V) (H : SimpleGraph W) :
    ℕ → V → W → Prop
  | 0, _, _ => True
  | k + 1, v, w =>
      ∃ e : G.neighborSet v ≃ H.neighborSet w,
        ∀ u : G.neighborSet v, RefinementIndist G H k u (e u)

/-- 1.0 **Colour refinement does not distinguish** `G` and `H`: for every `k`, some bijection of
the vertex sets pairs vertices with the same colour after `k` rounds (the colour histograms of
every round agree). -/
def RefinementIndistinguishable {V W : Type*} (G : SimpleGraph V) (H : SimpleGraph W) : Prop :=
  ∀ k, ∃ σ : V ≃ W, ∀ v, RefinementIndist G H k v (σ v)

variable (G : SimpleGraph V) (H : SimpleGraph W) [DecidableRel G.Adj] [DecidableRel H.Adj]

/-- 1.1 **Ramana–Scheinerman–Ullman.** Two finite graphs are fractionally isomorphic if and only
if they have a common equitable colouring. -/
theorem fractionallyIsomorphic_iff_exists_isCommonEquitableColouring :
    FractionallyIsomorphic G H ↔
      ∃ (χ : V → ℕ) (ψ : W → ℕ), IsCommonEquitableColouring G H χ ψ := by
  sorry

/-- 1.2 **Tinhofer.** Two finite graphs are fractionally isomorphic if and only if colour
refinement does not distinguish them. -/
theorem fractionallyIsomorphic_iff_refinementIndistinguishable :
    FractionallyIsomorphic G H ↔ RefinementIndistinguishable G H := by
  sorry

variable [DecidableEq V] [DecidableEq W]

/-- 1.3 **Main eigenvalues.** Fractionally isomorphic graphs have the same main eigenvalues. -/
theorem FractionallyIsomorphic.isMainEigenvalue_iff (h : FractionallyIsomorphic G H) (θ : ℝ) :
    GraphSpectra.SimpleGraph.IsMainEigenvalue G θ ↔
      GraphSpectra.SimpleGraph.IsMainEigenvalue H θ := by
  sorry

/-- 1.4 **The largest eigenvalue.** Fractionally isomorphic graphs on nonempty vertex sets have
the same largest adjacency eigenvalue. -/
theorem FractionallyIsomorphic.largestEigenvalue_eq [Nonempty V] [Nonempty W]
    (h : FractionallyIsomorphic G H) :
    SpectralGraphBounds.largestEigenvalue G = SpectralGraphBounds.largestEigenvalue H := by
  sorry

end Layer1

/-! ## Layer 2: homomorphism counts -/

section Layer2

variable {V W : Type*} [Fintype V] [Fintype W]

/-- 2.1 **Trees (Dell–Grohe–Rattan).** Two finite graphs receive equally many homomorphisms from
every finite tree if and only if they are fractionally isomorphic. -/
theorem forall_isTree_card_hom_eq_iff (G : SimpleGraph V) (H : SimpleGraph W) [DecidableRel G.Adj]
    [DecidableRel H.Adj] :
    (∀ (n : ℕ) (T : SimpleGraph (Fin n)), T.IsTree → Nat.card (T →g G) = Nat.card (T →g H)) ↔
      FractionallyIsomorphic G H := by
  sorry

/-- 2.2 **Paths (Dell–Grohe–Rattan).** Two finite graphs receive equally many homomorphisms from
every path if and only if `A_G X = X A_H` has a real `V × W` solution `X` with all row and column
sums `1` (not necessarily nonnegative). -/
theorem forall_card_hom_pathGraph_eq_iff (G : SimpleGraph V) (H : SimpleGraph W)
    [DecidableRel G.Adj] [DecidableRel H.Adj] :
    (∀ k : ℕ, Nat.card (SimpleGraph.pathGraph (k + 1) →g G) =
        Nat.card (SimpleGraph.pathGraph (k + 1) →g H)) ↔
      ∃ X : Matrix V W ℝ, G.adjMatrix ℝ * X = X * H.adjMatrix ℝ ∧ X *ᵥ 1 = 1 ∧ 1 ᵥ* X = 1 := by
  sorry

/-- 2.3 **Homomorphisms and injective homomorphisms (Lovász).** For every `k`, two graphs receive
equally many homomorphisms from every graph with at most `k` vertices if and only if they receive
equally many injective homomorphisms from every graph with at most `k` vertices. -/
theorem forall_card_hom_eq_iff_forall_card_injective_hom_eq (G : SimpleGraph V)
    (H : SimpleGraph W) (k : ℕ) :
    (∀ n ≤ k, ∀ F : SimpleGraph (Fin n), Nat.card (F →g G) = Nat.card (F →g H)) ↔
      ∀ n ≤ k, ∀ F : SimpleGraph (Fin n),
        Nat.card {φ : F →g G // Function.Injective φ} =
          Nat.card {φ : F →g H // Function.Injective φ} := by
  sorry

/-- 2.4 **Lovász's theorem.** Two finite graphs are isomorphic if and only if they receive equally
many homomorphisms from every graph with at most as many vertices as the larger of the two. -/
theorem nonempty_iso_iff_forall_card_hom_eq (G : SimpleGraph V) (H : SimpleGraph W) :
    Nonempty (G ≃g H) ↔
      ∀ n ≤ max (Fintype.card V) (Fintype.card W), ∀ F : SimpleGraph (Fin n),
        Nat.card (F →g G) = Nat.card (F →g H) := by
  sorry

end Layer2

/-! ## Layer 3: graphs identified by colour refinement -/

section Layer3

variable {V W : Type*} [Fintype V] [Fintype W]

/-- 3.1 **Discrete refinement identifies.** If colour refinement eventually separates every two
distinct vertices of `G`, then every graph fractionally isomorphic to `G` is isomorphic to `G`. -/
theorem nonempty_iso_of_refinementIndist_injective (G : SimpleGraph V) (H : SimpleGraph W)
    [DecidableRel G.Adj] [DecidableRel H.Adj]
    (hG : ∀ v w, (∀ k, RefinementIndist G G k v w) → v = w)
    (h : FractionallyIsomorphic G H) : Nonempty (G ≃g H) := by
  sorry

/-- 3.2 **Forests are identified (Arvind–Köbler–Rattan–Verbitsky).** Every graph fractionally
isomorphic to a forest is isomorphic to it. -/
theorem IsAcyclic.nonempty_iso_of_fractionallyIsomorphic {G : SimpleGraph V}
    {H : SimpleGraph W} [DecidableRel G.Adj] [DecidableRel H.Adj] (hG : G.IsAcyclic)
    (h : FractionallyIsomorphic G H) : Nonempty (G ≃g H) := by
  sorry

end Layer3

end TauCetiRoadmap.WeisfeilerLemanAndFractionalIsomorphism
