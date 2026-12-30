module

public import Mathlib.LinearAlgebra.Matrix.Rank

/-!
# Labelled matrices and column spans: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the definitions of
label-increasing matrices and column spans against the pinned Mathlib, with the inclusion of
column spans under label-increasing matrices and the column span over a field.
Section numbers refer to the README.

Other targets are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.RealisationOfMatrixRankFunctionals

/-! ## Layer 1: Labelled matrices and column spans -/

/-- README 1.1: a `κ × ι` matrix `t` is label-increasing from the labelling `a` of its columns to
the labelling `b` of its rows if `t_(k i) ≠ 0` implies `a i ≤ b k`. -/
def IsLabelIncreasing {T : Type*} [Preorder T] {R : Type*} [Zero R] {ι κ : Type*} (a : ι → T)
    (b : κ → T) (t : Matrix κ ι R) : Prop :=
  ∀ k i, t k i ≠ 0 → a i ≤ b k

/-- README 1.3: the column span `v[U] = Σ_i v_i · U_i ⊆ W^κ` of a family `U` of submodules of `W`
under a `κ × ι` matrix `v`, where `v_i · U_i = {(v_(k i) • w)_k : w ∈ U_i}` is the column image of
`U_i` under the `i`-th column of `v`. -/
def colSpan {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (U : ι → Submodule R W) (v : Matrix κ ι R) : Submodule R (κ → W) :=
  ⨆ i, (U i).map (LinearMap.pi fun k => v k i • LinearMap.id)

/-- README 1.3, label-increasing inclusion: for a monotone family `U` of submodules indexed by
labels and a matrix `q` that is label-increasing from `a'` to `a`, the column span of `v * q` over
`U ∘ a'` lies in the column span of `v` over `U ∘ a`. -/
theorem colSpan_mul_le_colSpan {T : Type*} [Preorder T] {R W : Type*} [CommRing R]
    [AddCommGroup W] [Module R W] {ι κ ρ : Type*} [Fintype κ] {U : T → Submodule R W}
    (hU : Monotone U) {a' : ι → T} {a : κ → T} {q : Matrix κ ι R}
    (hq : IsLabelIncreasing a' a q) (v : Matrix ρ κ R) :
    colSpan (U ∘ a') (v * q) ≤ colSpan (U ∘ a) v := by
  sorry

/-- README 1.3, field systems: over a field `K`, the column span of the constant family `K` under
`v` is the column space of `v`, and its dimension is the rank of `v`. -/
theorem finrank_colSpan_top {K : Type*} [Field K] {ι κ : Type*} [Fintype ι] [Fintype κ]
    (v : Matrix κ ι K) :
    Module.finrank K (colSpan (fun _ : ι => (⊤ : Submodule K K)) v) = v.rank := by
  sorry

end TauCetiRoadmap.RealisationOfMatrixRankFunctionals
