import Mathlib

/-!
# ℓ¹-embeddable finite metrics and the cut cone: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the definitions
they need; every definition has a real body. Every headline theorem of the README is statable at
the pins and is stated here. The README's routes and Checks are not restated.

A distance function on a finite type `X` is a function `d : X → X → ℝ`. Layer 1 defines cut
semimetrics, the cut cone, ℓ¹- and hypercube embeddings, proves the Assouad–Deza theorem with its
dimension and integrality refinements, and proves that the cut cone is closed. Layer 2 proves that
ℓ¹ distances are hypermetric and hypermetric distances are of negative type. Layer 3 settles four
and five points and gives the examples `K₂,₃` and `K₁,₁,₃`. Layer 4 embeds cycles in hypercubes
and Euclidean configurations in ℓ¹.
-/

namespace TauCetiRoadmap.L1MetricsAndTheCutCone

open Finset

variable {X : Type*} [Fintype X] [DecidableEq X]

/-! ## Layer 1: the cut cone -/

/-- **1.0** The cut semimetric of `S`: `1` when exactly one of `x, y` lies in `S`, else `0`. -/
def cutSemimetric (S : Finset X) (x y : X) : ℝ :=
  if (x ∈ S ↔ y ∈ S) then 0 else 1

/-- **1.0** The cut cone: nonnegative combinations of cut semimetrics, in `X → X → ℝ`. -/
abbrev cutCone (X : Type*) [Fintype X] [DecidableEq X] : PointedCone ℝ (X → X → ℝ) :=
  PointedCone.hull ℝ (Set.range (cutSemimetric (X := X)))

/-- **1.0** `d` is a semimetric: zero diagonal, symmetric, triangle inequality. -/
def IsSemimetric (d : X → X → ℝ) : Prop :=
  ∀ x y z, d x x = 0 ∧ d x y = d y x ∧ d x z ≤ d x y + d y z

/-- **1.0** `d` is ℓ¹-embeddable: `d x y = ∑ₖ |f x k - f y k|` for some `f : X → ℝᵐ`. -/
def IsL1Embeddable (d : X → X → ℝ) : Prop :=
  ∃ (m : ℕ) (f : X → Fin m → ℝ), ∀ x y, d x y = ∑ k, |f x k - f y k|

/-- **1.0** `d` is hypercube-embeddable: `d` is the Hamming distance of binary words `f x`. -/
def IsHypercubeEmbeddable (d : X → X → ℝ) : Prop :=
  ∃ (m : ℕ) (f : X → Fin m → Bool), ∀ x y, d x y = hammingDist (f x) (f y)

/-- **1.1** Assouad–Deza: a distance function on a finite set is ℓ¹-embeddable exactly when it
lies in the cut cone. -/
theorem isL1Embeddable_iff_mem_cutCone (d : X → X → ℝ) :
    IsL1Embeddable d ↔ d ∈ cutCone X := sorry

/-- **1.2** An ℓ¹-embeddable distance function on `n` points embeds in `ℓ¹` of dimension
`n(n-1)/2`. -/
theorem exists_l1Embedding_choose_two {d : X → X → ℝ} (hd : IsL1Embeddable d) :
    ∃ f : X → Fin ((Fintype.card X).choose 2) → ℝ, ∀ x y, d x y = ∑ k, |f x k - f y k| :=
  sorry

/-- **1.3** A rational-valued ℓ¹-embeddable distance function has a positive integer multiple that
is hypercube-embeddable. -/
theorem exists_isHypercubeEmbeddable_nsmul {d : X → X → ℝ} (hq : ∀ x y, ∃ q : ℚ, d x y = q)
    (hd : IsL1Embeddable d) :
    ∃ N : ℕ, 0 < N ∧ IsHypercubeEmbeddable (fun x y ↦ (N : ℝ) * d x y) := sorry

/-- **1.4** The cut cone of a finite type is closed in `X → X → ℝ`. -/
theorem isClosed_cutCone : IsClosed (cutCone X : Set (X → X → ℝ)) := sorry

/-! ## Layer 2: hypermetric and negative type inequalities -/

/-- **2.0** `d` is hypermetric: symmetric with zero diagonal, and
`∑_{x,y} b x b y d x y ≤ 0` for every integer weight `b` with `∑ b = 1`. -/
def IsHypermetric (d : X → X → ℝ) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y, d x y = d y x) ∧
    ∀ b : X → ℤ, ∑ x, b x = 1 → ∑ x, ∑ y, (b x : ℝ) * b y * d x y ≤ 0

/-- **2.0** `d` is of negative type: symmetric with zero diagonal, and
`∑_{x,y} b x b y d x y ≤ 0` for every real weight `b` with `∑ b = 0`. -/
def IsNegativeType (d : X → X → ℝ) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y, d x y = d y x) ∧
    ∀ b : X → ℝ, ∑ x, b x = 0 → ∑ x, ∑ y, b x * b y * d x y ≤ 0

/-- **2.1** Every ℓ¹-embeddable distance function is hypermetric. -/
theorem IsL1Embeddable.isHypermetric {d : X → X → ℝ} (hd : IsL1Embeddable d) :
    IsHypermetric d := sorry

/-- **2.2** Every hypermetric distance function is of negative type. -/
theorem IsHypermetric.isNegativeType {d : X → X → ℝ} (hd : IsHypermetric d) :
    IsNegativeType d := sorry

/-! ## Layer 3: few points -/

/-- **3.1** On at most four points every semimetric lies in the cut cone. -/
theorem mem_cutCone_of_card_le_four {d : X → X → ℝ} (hX : Fintype.card X ≤ 4)
    (hd : IsSemimetric d) : d ∈ cutCone X := sorry

/-- **3.2** The pentagonal inequality for the points `x₁, x₂, x₃` (weight `+1`) and `y₁, y₂`
(weight `-1`), not necessarily distinct. -/
def Pentagonal (d : X → X → ℝ) : Prop :=
  ∀ x₁ x₂ x₃ y₁ y₂ : X,
    d x₁ x₂ + d x₁ x₃ + d x₂ x₃ + d y₁ y₂ ≤
      d x₁ y₁ + d x₁ y₂ + d x₂ y₁ + d x₂ y₂ + d x₃ y₁ + d x₃ y₂

/-- **3.2** Deza: on at most five points a distance function lies in the cut cone exactly when it
is a semimetric satisfying the pentagonal inequalities. -/
theorem mem_cutCone_iff_of_card_le_five {d : X → X → ℝ} (hX : Fintype.card X ≤ 5) :
    d ∈ cutCone X ↔ IsSemimetric d ∧ Pentagonal d := sorry

/-- **3.3** The path metric of a graph, as a real distance function. -/
noncomputable def pathMetric {V : Type*} (G : SimpleGraph V) (u v : V) : ℝ := (G.dist u v : ℝ)

/-- **3.3** The path metric of `K₂,₃` is not of negative type, hence not ℓ¹-embeddable. -/
theorem not_isNegativeType_pathMetric_k23 :
    ¬ IsNegativeType (pathMetric (completeBipartiteGraph (Fin 2) (Fin 3))) := sorry

/-- **3.4** The complete tripartite graph `K₁,₁,₃`: the graph `K₂,₃` with an edge joining the two
vertices of the side with two vertices. -/
def k113 : SimpleGraph (Fin 2 ⊕ Fin 3) :=
  completeBipartiteGraph (Fin 2) (Fin 3) ⊔ SimpleGraph.edge (Sum.inl 0) (Sum.inl 1)

/-- **3.4** The path metric of `K₁,₁,₃` is a semimetric of negative type that is not
hypermetric. -/
theorem isNegativeType_and_not_isHypermetric_pathMetric_k113 :
    IsSemimetric (pathMetric k113) ∧ IsNegativeType (pathMetric k113) ∧
      ¬ IsHypermetric (pathMetric k113) := sorry

/-! ## Layer 4: cycles and Euclidean configurations -/

/-- **4.1** The path metric of an even cycle is hypercube-embeddable. -/
theorem isHypercubeEmbeddable_cycleGraph_of_even {n : ℕ} (hn : Even n) :
    IsHypercubeEmbeddable (pathMetric (SimpleGraph.cycleGraph n)) := sorry

/-- **4.2** The path metric of an odd cycle of length at least `3` is not hypercube-embeddable,
but twice it is. -/
theorem not_isHypercubeEmbeddable_cycleGraph_of_odd {n : ℕ} (hn : Odd n) (h3 : 3 ≤ n) :
    ¬ IsHypercubeEmbeddable (pathMetric (SimpleGraph.cycleGraph n)) ∧
      IsHypercubeEmbeddable (fun i j ↦ 2 * pathMetric (SimpleGraph.cycleGraph n) i j) := sorry

/-- **4.3** The Euclidean distances of finitely many points of `ℝᵖ` are ℓ¹-embeddable. -/
theorem isL1Embeddable_euclidean_dist {p : ℕ} (x : X → EuclideanSpace ℝ (Fin p)) :
    IsL1Embeddable (fun i j ↦ dist (x i) (x j)) := sorry

end TauCetiRoadmap.L1MetricsAndTheCutCone
