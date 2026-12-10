module

public import Mathlib

/-!
# Transfer-matrix spectral gaps and the Z₂ lattice gauge field: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states suggested forms of the roadmap's definitions and headline theorems against
Mathlib, with proofs left as `sorry`.

The open-box statements of `README.md` `2.4` (at most `12` neighbours per plaquette, the minimal
area `R T` of the flat rectangle, and the resulting uniform bound) are not stated here: the
plaquette complex of the open box is not defined in this file, which states only the abstract
bound `wilsonExpect_le_of_minArea`.
-/

@[expose] public section

namespace TauCetiRoadmap.LatticeTransferMatrixZ2Gauge

open Real Matrix

/-! ## Layer 1: Correlation decay from a transfer-matrix spectral gap -/

/-- `README.md`, `1.1`: if all non-vacuum eigenvalues of a real symmetric matrix `T`
lie in `[0, λ₁]`, the connected correlation `x ⬝ Tᵏ x - μ_{i₀}ᵏ c_{i₀}²` is bounded between
`0` and `λ₁ᵏ (x ⬝ x - c_{i₀}²)`. -/
theorem connected_bounds {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ}
    (hT : T.IsHermitian) (i0 : Fin n) {l1 : ℝ}
    (hlow : ∀ j, j ≠ i0 → 0 ≤ hT.eigenvalues j ∧ hT.eigenvalues j ≤ l1) (k : ℕ)
    (x : Fin n → ℝ) :
    0 ≤ x ⬝ᵥ ((T ^ k) *ᵥ x) -
        hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ∧
      x ⬝ᵥ ((T ^ k) *ᵥ x) -
        hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ≤
        l1 ^ k * (x ⬝ᵥ x - ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) := by
  sorry

/-- `README.md`, `1.2`: exponential decay of the connected correlation with spectral gap
`Δ = log (μ_{i₀} / λ₁)` when `0 < λ₁ < μ_{i₀}`. -/
theorem connected_le_exp {n : ℕ} {T : Matrix (Fin n) (Fin n) ℝ}
    (hT : T.IsHermitian) (i0 : Fin n) {l1 : ℝ} (hl1 : 0 < l1)
    (hgap : l1 < hT.eigenvalues i0)
    (hlow : ∀ j, j ≠ i0 → 0 ≤ hT.eigenvalues j ∧ hT.eigenvalues j ≤ l1) (k : ℕ)
    (x : Fin n → ℝ) :
    (x ⬝ᵥ ((T ^ k) *ᵥ x) -
        hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) /
        hT.eigenvalues i0 ^ k ≤
      Real.exp (-(Real.log (hT.eigenvalues i0 / l1) * k)) * (x ⬝ᵥ x) := by
  sorry

/-! ## Layer 2: The Z₂ lattice gauge field on a finite plaquette complex -/

section Z2

open Finset

variable {P L : Type*} [Fintype P] [DecidableEq P] [Fintype L] [DecidableEq L]

/-- The sign `(-1) ^ x` of `x : ZMod 2`. -/
def z2Sign (x : ZMod 2) : ℝ := if x = 0 then 1 else -1

/-- The plaquette variable `u_p(σ) = ∑_l inc p l · σ_l` of a link configuration `σ`. -/
def plaqVar (inc : P → L → ZMod 2) (σ : L → ZMod 2) (p : P) : ZMod 2 := ∑ l, inc p l * σ l

/-- The boundary `∂S` of a set `S` of plaquettes, as a link configuration. -/
def plaqBoundary (inc : P → L → ZMod 2) (S : Finset P) : L → ZMod 2 :=
  fun l => ∑ p ∈ S, inc p l

/-- The Wilson weight `∏_p exp (β · (-1) ^ u_p(σ))`. -/
noncomputable def z2Weight (inc : P → L → ZMod 2) (β : ℝ) (σ : L → ZMod 2) : ℝ :=
  ∏ p, Real.exp (β * z2Sign (plaqVar inc σ p))

/-- The partition function `Z_β = ∑_σ w_β(σ)`. -/
noncomputable def z2Partition (inc : P → L → ZMod 2) (β : ℝ) : ℝ := ∑ σ, z2Weight inc β σ

/-- The Wilson-loop expectation `⟨W(∂S)⟩_β`. -/
noncomputable def wilsonExpect (inc : P → L → ZMod 2) (β : ℝ) (S : Finset P) : ℝ :=
  (∑ σ, z2Weight inc β σ * z2Sign (∑ l, plaqBoundary inc S l * σ l)) / z2Partition inc β

/-- The string tension `σ_β = -log (tanh β)`. -/
noncomputable def stringTension (β : ℝ) : ℝ := -Real.log (Real.tanh β)

/-- `README.md`, `2.1`: with no 3-cells, `⟨W(∂S)⟩_β = tanh(β)^|S|`. -/
theorem wilsonExpect_eq_tanh_pow {inc : P → L → ZMod 2}
    (hs : Function.Surjective (plaqVar inc)) (β : ℝ) (S : Finset P) :
    wilsonExpect inc β S = Real.tanh β ^ S.card := by
  sorry

/-- `README.md`, `2.1` (sanity check): the string tension is positive for `β > 0`. -/
theorem stringTension_pos {β : ℝ} (hβ : 0 < β) : 0 < stringTension β := by
  sorry

/-- `README.md`, `2.1`: the area law `⟨W(∂S)⟩_β = exp (-σ_β |S|)`. -/
theorem wilsonExpect_eq_exp {inc : P → L → ZMod 2}
    (hs : Function.Surjective (plaqVar inc)) {β : ℝ} (hβ : 0 < β) (S : Finset P) :
    wilsonExpect inc β S = Real.exp (-(stringTension β * S.card)) := by
  sorry

/-- The high-temperature sum `∑_{γ : ∂γ = c} t^|γ|`. -/
noncomputable def highTempSum (inc : P → L → ZMod 2) (t : ℝ) (c : L → ZMod 2) : ℝ :=
  ∑ γ ∈ (univ : Finset P).powerset with plaqBoundary inc γ = c, t ^ γ.card

/-- `README.md`, `2.2`: the high-temperature expansion of a Wilson loop. -/
theorem wilsonExpect_eq_highTempSum (inc : P → L → ZMod 2) (β : ℝ) (S : Finset P) :
    wilsonExpect inc β S =
      highTempSum inc (Real.tanh β) (plaqBoundary inc S) / highTempSum inc (Real.tanh β) 0 := by
  sorry

/-- Two plaquettes are adjacent when they are distinct and share a link. -/
def PlaqAdj (inc : P → L → ZMod 2) (p q : P) : Prop := p ≠ q ∧ ∃ l, inc p l ≠ 0 ∧ inc q l ≠ 0

/-- A plaquette is a seed of a link configuration `c` when it touches a link of `c`. -/
def IsSeed (inc : P → L → ZMod 2) (c : L → ZMod 2) (p : P) : Prop :=
  ∃ l, c l ≠ 0 ∧ inc p l ≠ 0

open Classical in
/-- `README.md`, `2.4`: uniform area law from a degree bound and a minimal area. -/
theorem wilsonExpect_le_of_minArea {inc : P → L → ZMod 2} {Δ : ℕ}
    (hdeg : ∀ p, #{q | PlaqAdj inc p q} ≤ Δ) {β t' a : ℝ} (hβ : 0 ≤ β)
    (htt' : Real.tanh β ≤ t') (ht' : 0 < t') (ha : 0 ≤ a) (hta : t' * (1 + a) ^ Δ ≤ a)
    (S : Finset P) {m : ℕ}
    (hmin : ∀ γ : Finset P, plaqBoundary inc γ = plaqBoundary inc S → m ≤ γ.card) :
    wilsonExpect inc β S ≤
      (Real.tanh β / t') ^ m * (1 + a) ^ #{p | IsSeed inc (plaqBoundary inc S) p} := by
  sorry

end Z2

/-- The transfer matrix `T_β` of a single Z₂ link on `ℓ²(ℤ/2)`. -/
noncomputable def z2Transfer (β : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![Real.exp β, Real.exp (-β); Real.exp (-β), Real.exp β]

/-- `README.md`, `2.3`: `T_β` is symmetric. -/
theorem z2Transfer_isHermitian (β : ℝ) : (z2Transfer β).IsHermitian := by
  sorry

/-- `README.md`, `2.3`: the eigenvalues of `T_β` are `2 cosh β` (at a leading index `i0`) and
`2 sinh β`; for `β > 0` this is the setting of `connected_le_exp` with `l1 = 2 sinh β`. -/
theorem z2Transfer_eigenvalues (β : ℝ) :
    ∃ i0 : Fin 2, (z2Transfer_isHermitian β).eigenvalues i0 = 2 * Real.cosh β ∧
      ∀ j, j ≠ i0 → (z2Transfer_isHermitian β).eigenvalues j = 2 * Real.sinh β := by
  sorry

/-- `README.md`, `2.3` (sanity check): `T_β |+⟩ = 2 cosh β |+⟩`. -/
theorem z2Transfer_mulVec_plus (β : ℝ) :
    z2Transfer β *ᵥ ![1, 1] = (2 * Real.cosh β) • ![(1 : ℝ), 1] := by
  sorry

/-- `README.md`, `2.3` (sanity check): `T_β |−⟩ = 2 sinh β |−⟩`. -/
theorem z2Transfer_mulVec_minus (β : ℝ) :
    z2Transfer β *ᵥ ![1, -1] = (2 * Real.sinh β) • ![(1 : ℝ), -1] := by
  sorry

/-- `README.md`, `2.3` (sanity check): `⟨−|T_βⁿ|−⟩ / ⟨+|T_βⁿ|+⟩ = tanh(β)ⁿ`. -/
theorem z2Transfer_correlation (β : ℝ) (n : ℕ) :
    (![1, -1] ⬝ᵥ ((z2Transfer β ^ n) *ᵥ ![1, -1])) /
        (![1, 1] ⬝ᵥ ((z2Transfer β ^ n) *ᵥ ![1, 1])) = Real.tanh β ^ n := by
  sorry

/-- `README.md`, `2.3` (sanity check): the log-ratio of the two eigenvalues is the string
tension. -/
theorem log_cosh_div_sinh_eq_stringTension {β : ℝ} (hβ : 0 < β) :
    Real.log ((2 * Real.cosh β) / (2 * Real.sinh β)) = stringTension β := by
  sorry

/-- `README.md`, `2.3` (sanity check): `T_β` is positive semidefinite for `β ≥ 0`. -/
theorem z2Transfer_posSemidef {β : ℝ} (hβ : 0 ≤ β) : (z2Transfer β).PosSemidef := by
  sorry

end TauCetiRoadmap.LatticeTransferMatrixZ2Gauge
