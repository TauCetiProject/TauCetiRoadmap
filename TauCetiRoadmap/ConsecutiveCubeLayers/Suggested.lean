import Mathlib
import TauCeti.Analysis.SpecialFunctions.BinaryEntropy

/-!
# Induced incidences between consecutive layers of the Boolean cube

The roadmap is `README.md`. This file suggests signatures for the main definitions and
theorems. All headline theorems are statable against the pinned libraries and appear here
with `sorry`. The README gives the full specification, including the supporting lemmas and
checks.
-/

namespace TauCetiRoadmap.ConsecutiveCubeLayers

open Finset Filter Topology

/-! ## Layer 1. Induced incidence patterns -/

/-- §1.1. The labels are distinct within each part and have consecutive ranks.
Inclusion holds exactly for the edges of `g`. -/
def Represents {I : Type*} {J : Type*} {U : Type*} (g : I → J → Prop) (k : ℕ)
    (a : I → Finset U) (b : J → Finset U) : Prop :=
  Function.Injective a ∧ Function.Injective b ∧
  (∀ i, (a i).card = k) ∧ (∀ j, (b j).card = k + 1) ∧
  ∀ i j, g i j ↔ a i ⊆ b j

/-- §1.1. The given parts admit an induced representation in a finite Boolean cube. -/
def Layered {I : Type*} {J : Type*} (g : I → J → Prop) : Prop :=
  ∃ (d k : ℕ) (a : I → Finset (Fin d)) (b : J → Finset (Fin d)),
    Represents g k a b

/-- §1.2. With `s` possible membership profiles, the labels have ranks `s` and `s + 1`
on a common set of `2 * s + 1` coordinates. -/
def bounded {I : Type*} {J : Type*} [Fintype I] [Fintype J] (g : I → J → Prop) : Prop :=
  let s : ℕ := 2 ^ (Fintype.card I + Fintype.card J)
  ∃ (a : I → Finset (Fin (2 * s + 1))) (b : J → Finset (Fin (2 * s + 1))),
    Represents g s a b

/-- §1.2. Fixing both the dimension and the ranks by the profile bound preserves
representability for finite parts. -/
theorem layered_iff_bounded {I : Type*} {J : Type*} [Fintype I] [Fintype J]
    (g : I → J → Prop) : Layered g ↔ bounded g := by
  sorry

/-! ## Layer 2. Extremal counting -/

/-- §2.1. All inclusion pairs from the first family to the second. -/
def edges {U : Type*} [DecidableEq U] (A B : Finset (Finset U)) : Finset (Finset U × Finset U) :=
  (A ×ˢ B).filter (fun z => z.1 ⊆ z.2)

/-- §2.1. The exact edge counts attained at part sizes `m` and `n` over all finite
dimensions and all pairs of consecutive ranks. -/
def attainable (m n : ℕ) : Set ℕ :=
  {e | ∃ (d k : ℕ) (A B : Finset (Finset (Fin d))),
    Set.Sized k (A : Set (Finset (Fin d))) ∧
    Set.Sized (k + 1) (B : Set (Finset (Fin d))) ∧
    A.card = m ∧ B.card = n ∧ (edges A B).card = e}

/-- §2.1. The maximum number of inclusions for the prescribed part sizes. -/
noncomputable def D (m n : ℕ) : ℕ := by
  classical
  exact Nat.findGreatest (fun e => e ∈ attainable m n) (m * n)

/-- §2.1. Some pair of families attains `D m n` and every such pair has at most
`D m n` edges. -/
theorem isGreatest_edges (m n : ℕ) :
    IsGreatest (attainable m n) (D m n) := by
  sorry

/-! ## Layer 3. Entropy and splitting -/

/-- §3.1. The coefficient for natural logarithms, with value zero at both endpoints. -/
noncomputable def rate (x : ℝ) : ℝ := x * (1 - x) / Real.binEntropy x

/-- §3.1. The coefficient for base-two logarithms. -/
noncomputable def F (x : ℝ) : ℝ := rate x * Real.log 2

/-- §3.1. The base-two coefficient is concave on the closed unit interval. -/
theorem concave_F : ConcaveOn ℝ (Set.Icc 0 1) F := by
  sorry

/-- §3.1. Entropy bounds the crossing term when both children have lower proportion `q`. -/
theorem crossing {t q : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1)
    (hq : q ∈ Set.Icc (0 : ℝ) 1) :
    min (t * q) ((1 - t) * (1 - q)) ≤ Real.binEntropy t * rate q := by
  sorry

/-! ## Layer 4. Sharp density for prescribed part sizes -/

/-- §4.1. The total number of vertices as a real number. -/
noncomputable def size (m n : ℕ) : ℝ := (m : ℝ) + n

/-- §4.1. The lower part's share of the vertices, with value zero when both parts are empty. -/
noncomputable def propn (m n : ℕ) : ℝ := m / size m n

/-- §4.3. Along any filter where the total size diverges and the lower proportion
tends to an interior point `q`, the normalized maximum tends to `F q`. -/
theorem density {α : Type*} {l : Filter α} {m n : α → ℕ} {q : ℝ}
    (hs : Tendsto (fun i => size (m i) (n i)) l atTop)
    (hq : q ∈ Set.Ioo (0 : ℝ) 1)
    (hp : Tendsto (fun i => propn (m i) (n i)) l (𝓝 q)) :
    Tendsto (fun i => (D (m i) (n i) : ℝ) /
      (size (m i) (n i) * Real.logb 2 (size (m i) (n i)))) l (𝓝 (F q)) := by
  sorry

/-- §4.3. For equal parts the leading coefficient relative to `m log₂ m` is one half. -/
theorem square :
    Tendsto (fun m : ℕ => (D m m : ℝ) / (m * Real.logb 2 m))
      atTop (𝓝 (1 / 2)) := by
  sorry

end TauCetiRoadmap.ConsecutiveCubeLayers
