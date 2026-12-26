module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.GroupTheory.Commensurable

/-!
# Restriction spaces of stations, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib and
Tau Ceti and each with `sorry`, the roadmap's headline theorems that are statable there, with the two
definitions they need.

Stated here (README Layer 0): weighted lengths of finite families of submodules (README 0.22).
The weighted length `weightedLength` is additive along a chain whose ends are commensurable
(`weightedLength_add`, 0.22(a)) and monotone between commensurable families for nonnegative weights
(`weightedLength_le_of_commensurable`, 0.22(c)); the weighted debt `weightedDebt` is additive along
commensurable families (`weightedDebt_add`, 0.22(f)).

Not statable at the pins:

* the existence of atlases under the prism statement (README 1.1(b)), and the volume of the floor
  (README 1.6(h)): for a prime of a station's menu and a hyperfinite type whose size relative to the
  lanes is moderate, the volume of the floor in the integral land is `≈ 2·bar·multiple·bar²`;
* the clearing exponents of a slot (README 3.11) and the depth of a lattice mode (README 3.13(d));
* the volume of the node of a pairing (README 4.19(e)): `vol(joint, freejoint) ≈ s.t·ν_t·log p`.

These are about prisms and the prism statement (PressureLawsAndTaggedPacketsPartIII), the lattices
of one prism with their cabins and power lattices (RestrictionSpacesOfStationsPartIV), station
parameters, slots, lattice modes and pairings (RestrictionSpacesOfStations,
RestrictionSpacesOfStationsPartII), and internal types, scales and residue fields
(HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII). Neither Mathlib nor Tau Ceti has
these carriers at the pins, and this file imports no roadmap's file.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.RestrictionSpacesOfStationsPartV

/-! ## Layer 0: weighted lengths of submodules and geometric meshes -/

/-- README 0.22: the *weighted length* of two families `X = (X_c)` and `Y = (Y_c)` of submodules
of modules `M_c` over rings `R_c`, indexed by a finite type `C`, with real weights `w_c`:
`Σ_c w_c · log [Y_c : X_c ∩ Y_c]`, the index being the relative index of the underlying additive
subgroups (`0` when infinite, and `Real.log 0 = 0`). -/
def weightedLength {C : Type*} [Fintype C] {R : C → Type*} [∀ c, Ring (R c)]
    {M : C → Type*} [∀ c, AddCommGroup (M c)] [∀ c, Module (R c) (M c)]
    (w : C → ℝ) (X Y : (c : C) → Submodule (R c) (M c)) : ℝ :=
  ∑ c, w c * Real.log ((X c).toAddSubgroup.relIndex (Y c).toAddSubgroup : ℝ)

/-- README 0.22: the *weighted debt* `vol_w(X, Y) − vol_w(Y, X)` of two families of
submodules. -/
def weightedDebt {C : Type*} [Fintype C] {R : C → Type*} [∀ c, Ring (R c)]
    {M : C → Type*} [∀ c, AddCommGroup (M c)] [∀ c, Module (R c) (M c)]
    (w : C → ℝ) (X Y : (c : C) → Submodule (R c) (M c)) : ℝ :=
  weightedLength w X Y - weightedLength w Y X

/-- README 0.22(a): for every real weight, if `X ≤ Y ≤ Z` componentwise and `X_c` and `Z_c` are
commensurable at every `c`, then `vol_w(X, Y) + vol_w(Y, Z) = vol_w(X, Z)`. -/
theorem weightedLength_add {C : Type*} [Fintype C] {R : C → Type*} [∀ c, Ring (R c)]
    {M : C → Type*} [∀ c, AddCommGroup (M c)] [∀ c, Module (R c) (M c)]
    (w : C → ℝ) (X Y Z : (c : C) → Submodule (R c) (M c))
    (hXZ : ∀ c, (X c).toAddSubgroup.Commensurable (Z c).toAddSubgroup)
    (hXY : X ≤ Y) (hYZ : Y ≤ Z) :
    weightedLength w X Y + weightedLength w Y Z = weightedLength w X Z := by
  sorry

/-- README 0.22(c): for nonnegative weights, if `W_c` and `Z_c` are commensurable at every `c`,
`W ≤ X` and `Y ≤ Z`, then `vol_w(X, Y) ≤ vol_w(W, Z)`. -/
theorem weightedLength_le_of_commensurable {C : Type*} [Fintype C] {R : C → Type*}
    [∀ c, Ring (R c)] {M : C → Type*} [∀ c, AddCommGroup (M c)] [∀ c, Module (R c) (M c)]
    (w : C → ℝ) (hw : ∀ c, 0 ≤ w c) (W X Y Z : (c : C) → Submodule (R c) (M c))
    (hWZ : ∀ c, (W c).toAddSubgroup.Commensurable (Z c).toAddSubgroup)
    (hWX : W ≤ X) (hYZ : Y ≤ Z) :
    weightedLength w X Y ≤ weightedLength w W Z := by
  sorry

/-- README 0.22(f): for every real weight, if `X_c, Y_c` and `Y_c, Z_c` are commensurable at every
`c`, then `debt_w(X, Y) + debt_w(Y, Z) = debt_w(X, Z)`. -/
theorem weightedDebt_add {C : Type*} [Fintype C] {R : C → Type*} [∀ c, Ring (R c)]
    {M : C → Type*} [∀ c, AddCommGroup (M c)] [∀ c, Module (R c) (M c)]
    (w : C → ℝ) (X Y Z : (c : C) → Submodule (R c) (M c))
    (hXY : ∀ c, (X c).toAddSubgroup.Commensurable (Y c).toAddSubgroup)
    (hYZ : ∀ c, (Y c).toAddSubgroup.Commensurable (Z c).toAddSubgroup) :
    weightedDebt w X Y + weightedDebt w Y Z = weightedDebt w X Z := by
  sorry

end TauCetiRoadmap.RestrictionSpacesOfStationsPartV

