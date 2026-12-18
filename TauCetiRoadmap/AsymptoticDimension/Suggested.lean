module

import Mathlib

/-!
# AsymptoticDimension: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

The statements about groups are written with word lengths: `WordAsdimLE P n` unfolds `AsdimLE`
for the word metric of `P` into a colouring `c` and a choice `p` of patch, and `wordAsdimLE_iff`
compares the two for the metric of Mathlib's `Group.Generators.normedGroup`. The hypothesis of
the last theorem is the four-point condition for the word metric, written out.

Stated here: dimension zero at a scale, `AsdimLE` and `asdim` (§1.1); the equivalent forms
(§1.2); coarse embeddings (§2.1); unions (§2.2); products (§2.3); bounded spaces and the line
(§3.1); trees (§3.2); the covering theorem and normed spaces (§3.3); groups (§§4.1–4.3).

Not stated here, with what each lacks:
* quasi-isometry invariance (§2.1): `Metric.QuasiIsometric` is QuasiIsometries §1.5 and is not at
  the pins; the theorem for coarse embeddings, which gives it, is stated;
* `1 ≤ asdim X` for an unbounded coarsely connected space (§3.1): `Metric.ripsGraph` is
  QuasiIsometries §2.1;
* `Group.asdim` as a value (§4.1): it is the common value over the finite generating families,
  by QuasiIsometries §3.3, so the group statements are about `WordAsdimLE P n` for one family;
* `Group.IsHyperbolic` (§4.3): it is HyperbolicGroups §4.1.
-/

namespace TauCetiRoadmap.AsymptoticDimension

open scoped NNReal

variable {X Y : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y]

/-! ## Layer 1: the definition -/

/-- `s` is covered by a uniformly bounded family of pairwise `r`-disjoint sets (§1.1). -/
def HasDimZeroAtScale (s : Set X) (r : ℝ≥0) : Prop :=
  ∃ (D : ℝ≥0) (𝒰 : Set (Set X)), s ⊆ ⋃₀ 𝒰 ∧
    (∀ U ∈ 𝒰, ∀ x ∈ U, ∀ y ∈ U, dist x y ≤ D) ∧
    𝒰.Pairwise fun U V ↦ ∀ x ∈ U, ∀ y ∈ V, (r : ℝ) < dist x y

/-- The asymptotic dimension of `X` is at most `n` (§1.1). -/
def AsdimLE (X : Type*) [PseudoMetricSpace X] (n : ℕ) : Prop :=
  ∀ r : ℝ≥0, ∃ s : Fin (n + 1) → Set X,
    (⋃ i, s i) = Set.univ ∧ ∀ i, HasDimZeroAtScale (s i) r

/-- The asymptotic dimension (§1.1). -/
noncomputable def asdim (X : Type*) [PseudoMetricSpace X] : ℕ∞ :=
  ⨅ n : {n : ℕ // AsdimLE X n}, ((n : ℕ) : ℕ∞)

/-- The asymptotic dimension is at most `n` iff `AsdimLE X n` holds (§1.1). -/
theorem asdim_le_iff (n : ℕ) : asdim X ≤ n ↔ AsdimLE X n := by
  sorry

/-- Covers in which a ball of radius `r` meets at most `n + 1` members (§1.2 (b)). -/
theorem asdimLE_iff_multiplicity (n : ℕ) :
    AsdimLE X n ↔ ∀ r : ℝ≥0, ∃ (D : ℝ≥0) (𝒰 : Set (Set X)), ⋃₀ 𝒰 = Set.univ ∧
      (∀ U ∈ 𝒰, ∀ x ∈ U, ∀ y ∈ U, dist x y ≤ D) ∧
      ∀ x : X, {U ∈ 𝒰 | (U ∩ Metric.closedBall x r).Nonempty}.encard ≤ n + 1 := by
  sorry

/-- Covers of order at most `n + 1` in which every ball of radius `L` lies in a member
(§1.2 (c)). -/
theorem asdimLE_iff_lebesgue (n : ℕ) :
    AsdimLE X n ↔ ∀ L : ℝ≥0, ∃ (D : ℝ≥0) (𝒰 : Set (Set X)),
      (∀ U ∈ 𝒰, ∀ x ∈ U, ∀ y ∈ U, dist x y ≤ D) ∧
      (∀ x : X, {U ∈ 𝒰 | x ∈ U}.encard ≤ n + 1) ∧
      ∀ x : X, ∃ U ∈ 𝒰, Metric.closedBall x L ⊆ U := by
  sorry

/-! ## Layer 2: permanence -/

/-- A coarse embedding does not lower the asymptotic dimension of the target (§2.1). -/
theorem asdim_le_of_coarseEmbedding (f : X → Y)
    (h₁ : ∀ R : ℝ≥0, ∃ S : ℝ≥0, ∀ x x', dist x x' ≤ R → dist (f x) (f x') ≤ S)
    (h₂ : ∀ S : ℝ≥0, ∃ R : ℝ≥0, ∀ x x', dist (f x) (f x') ≤ S → dist x x' ≤ R) :
    asdim X ≤ asdim Y := by
  sorry

/-- The finite union theorem (§2.2). -/
theorem asdim_union (A B : Set X) : asdim ↥(A ∪ B) = max (asdim A) (asdim B) := by
  sorry

/-- The product theorem (§2.3). -/
theorem asdim_prod_le : asdim (X × Y) ≤ asdim X + asdim Y := by
  sorry

/-! ## Layer 3: computations -/

/-- A bounded space has asymptotic dimension `0` (§3.1). -/
theorem asdim_eq_zero_of_boundedSpace [BoundedSpace X] : asdim X = 0 := by
  sorry

/-- The integers have asymptotic dimension `1` (§3.1). -/
theorem asdim_int : asdim ℤ = 1 := by
  sorry

/-- The real line has asymptotic dimension `1` (§3.1). -/
theorem asdim_real : asdim ℝ = 1 := by
  sorry

/-- A tree with its path metric has asymptotic dimension at most `1` (§3.2). -/
theorem asdimLE_one_of_isTree (T : SimpleGraph X) (hT : T.IsTree)
    (hdist : ∀ x y, dist x y = T.dist x y) : AsdimLE X 1 := by
  sorry

/-- The covering theorem for the simplex (§3.3). -/
theorem exists_mem_of_closed_cover_stdSimplex {n : ℕ} {κ : Type*} [Finite κ]
    (F : κ → Set (Convexity.StdSimplex ℝ (Fin (n + 1)))) (hF : ∀ j, IsClosed (F j))
    (hcover : ⋃ j, F j = Set.univ) (hfacet : ∀ j, ∃ i, ∀ x ∈ F j, x.weights i ≠ 0) :
    ∃ x, ∃ t : Finset κ, t.card = n + 1 ∧ ∀ j ∈ t, x ∈ F j := by
  sorry

/-- The asymptotic dimension of a finite-dimensional real normed space (§3.3). -/
theorem asdim_eq_finrank (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] : asdim E = Module.finrank ℝ E := by
  sorry

/-- The lattice `ℤⁿ` has asymptotic dimension `n` (§3.3). -/
theorem asdim_pi_int (n : ℕ) : asdim (Fin n → ℤ) = n := by
  sorry

/-! ## Layer 4: groups -/

variable {G H ι κ : Type*} [Group G] [Group H]

/-- `Metric.AsdimLE P.WithWordMetric n`, written with word lengths: at every scale `r` there
are a colouring `c` and a choice `p` of patch such that patches are `D`-bounded and two patches
of one colour are more than `r` apart (§4.1). -/
def WordAsdimLE (P : Group.Generators G ι) (n : ℕ) : Prop :=
  ∀ r : ℕ, ∃ (D : ℕ) (c : G → Fin (n + 1)) (p : G → G), ∀ g h, c g = c h →
    (p g = p h → P.wordLength (g⁻¹ * h) ≤ D) ∧ (p g ≠ p h → r < P.wordLength (g⁻¹ * h))

/-- `WordAsdimLE P n` is `AsdimLE` for the word metric of `P` (§4.1). -/
theorem wordAsdimLE_iff (P : Group.Generators G ι) (n : ℕ) :
    WordAsdimLE P n ↔ @AsdimLE G P.normedGroup.toPseudoMetricSpace n := by
  sorry

/-- The asymptotic dimension is monotone under injective homomorphisms (§4.1). -/
theorem WordAsdimLE.of_injective [Finite ι] [Finite κ] {P : Group.Generators G ι} {n : ℕ}
    (h : WordAsdimLE P n) (Q : Group.Generators H κ) (u : H →* G)
    (hu : Function.Injective u) : WordAsdimLE Q n := by
  sorry

/-- Asymptotic dimension `0` characterizes finite groups (§4.1). -/
theorem wordAsdimLE_zero_iff [Finite ι] (P : Group.Generators G ι) :
    WordAsdimLE P 0 ↔ Finite G := by
  sorry

/-- The asymptotic dimension of `ℤ^d` is `d` (§4.2). -/
theorem wordAsdimLE_freeAbelian_iff {d : ℕ}
    (P : Group.Generators (Multiplicative (Fin d → ℤ)) (Fin d))
    (hP : ∀ i, P.val i = Multiplicative.ofAdd (Pi.single i (1 : ℤ))) (n : ℕ) :
    WordAsdimLE P n ↔ d ≤ n := by
  sorry

/-- The asymptotic dimension of a free group of positive rank is `1` (§4.2). -/
theorem wordAsdimLE_freeGroup_iff {k : ℕ} (hk : k ≠ 0)
    (P : Group.Generators (FreeGroup (Fin k)) (Fin k)) (hP : P.val = FreeGroup.of) (n : ℕ) :
    WordAsdimLE P n ↔ 1 ≤ n := by
  sorry

/-- A group containing `ℤ^d` for every `d` has infinite asymptotic dimension (§4.2). -/
theorem not_wordAsdimLE_of_forall_injective [Finite ι] (P : Group.Generators G ι)
    (h : ∀ d : ℕ, ∃ u : Multiplicative (Fin d → ℤ) →* G, Function.Injective u) (n : ℕ) :
    ¬WordAsdimLE P n := by
  sorry

/-- A group whose word metric satisfies the four-point condition has finite asymptotic
dimension (§4.3). -/
theorem exists_wordAsdimLE_of_fourPoint [Finite ι] (P : Group.Generators G ι) (δ : ℕ)
    (hδ : ∀ w x y z : G, P.wordLength (w⁻¹ * x) + P.wordLength (y⁻¹ * z) ≤
      max (P.wordLength (w⁻¹ * y) + P.wordLength (x⁻¹ * z))
        (P.wordLength (w⁻¹ * z) + P.wordLength (x⁻¹ * y)) + δ) :
    ∃ n, WordAsdimLE P n := by
  sorry

end TauCetiRoadmap.AsymptoticDimension
