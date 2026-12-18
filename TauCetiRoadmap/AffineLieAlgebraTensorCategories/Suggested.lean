import Mathlib

/-!
# Tensor categories of affine Lie algebras: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is README.md.
These statements test the numerical conventions that every comparison in the roadmap uses.

* Conventions: the Kazhdan–Lusztig parameter `q = exp(πi/κ)` and the identity
  `exp(2πi h_λ) = s^(L (λ, λ+2ρ))` between the vertex-algebra twist and the quantum-group twist.
* §§0.3, 2.2 and 5.2: the values `(λ, λ+2ρ)` and conformal weights for `E₈` at level `2`, read
  from Mathlib's Bourbaki-numbered Cartan matrix `CartanMatrix.E 8`.
* §3.3: the Kac–Peterson `S`-matrix of `sl₂` at level `k` is the normalized sine matrix.

The headline theorems are not statable at the pins. The categories `O_κ` and `Õ_k` need the
braided tensor structures of VertexOperatorAlgebrasAndTensorCategories Layers 9–10, which do not
exist yet; the Kazhdan–Lusztig and Finkelberg equivalences also need the categories `Rep_q(G)`
and `C(G, q, s)` of QuantumGroupsAtRootsOfUnity, built from Lusztig's integral form, which is not
at the pins; the Kac–Peterson transformation for general `g` needs the theta functions of §3.1
and the Weyl–Kac formula of KacMoody §4.4 on the affine Weyl group action.
-/

namespace TauCetiRoadmap.AffineLieAlgebraTensorCategories

noncomputable section

open Complex Matrix

/-- The Kazhdan–Lusztig parameter `q = exp(πi/κ)` at shifted level `κ = k + h∨` (simply laced
normalization). -/
def klParameter (κ : ℂ) : ℂ := exp ((Real.pi : ℂ) * I / κ)

/-- For a symmetric Cartan matrix `A` (simply laced, roots of squared length `2`) and a weight
`λ` in fundamental-weight coordinates, the value `(λ, λ + 2ρ) = λᵀ A⁻¹ (λ + 2ρ)`, with
`ρ = Σ ωᵢ`. -/
def casimirValue {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (lam : Fin n → ℤ) : ℚ :=
  let G : Matrix (Fin n) (Fin n) ℚ := (A.map (Int.cast : ℤ → ℚ))⁻¹
  let l : Fin n → ℚ := fun i => (lam i : ℚ)
  l ⬝ᵥ (G *ᵥ (l + fun _ => 2))

/-- The conformal weight `h_λ = (λ, λ + 2ρ)/(2κ)` of the top of `L(k, λ)`. -/
def conformalWeight {n : ℕ} (A : Matrix (Fin n) (Fin n) ℤ) (κ : ℚ) (lam : Fin n → ℤ) : ℚ :=
  casimirValue A lam / (2 * κ)

/-- The vertex-algebra twist `exp(2πi h)` equals the quantum-group twist `s^n` for
`s = exp(πi/(Lκ))`, when `(λ, λ+2ρ) = n/L`. -/
theorem exp_twist_eq_zpow (κ : ℂ) (hκ : κ ≠ 0) (L : ℕ) (hL : L ≠ 0) (n : ℤ) :
    exp (2 * (Real.pi : ℂ) * I * (((n : ℂ) / L) / (2 * κ))) = exp ((Real.pi : ℂ) * I / (L * κ)) ^ n := by
  sorry

/-- §2.2, Check: for `E₈`, `(ω₈, ω₈ + 2ρ) = 60` (the adjoint weight, index `7`). -/
theorem casimirValue_E8_omega8 : casimirValue (CartanMatrix.E 8) (Pi.single 7 1) = 60 := by
  sorry

/-- §2.2, Check: for `E₈`, `(ω₁, ω₁ + 2ρ) = 96` (index `0`). -/
theorem casimirValue_E8_omega1 : casimirValue (CartanMatrix.E 8) (Pi.single 0 1) = 96 := by
  sorry

/-- §5.2: at level `2` (`κ = 32`) the conformal weights of `E₈` are `15/16` and `3/2`. -/
theorem conformalWeight_E8_level_two :
    conformalWeight (CartanMatrix.E 8) 32 (Pi.single 7 1) = 15 / 16 ∧
      conformalWeight (CartanMatrix.E 8) 32 (Pi.single 0 1) = 3 / 2 := by
  sorry

/-- §2.2, Check: for `E₆` at level `1` (`κ = 13`), `h_{ω₁} = 2/3`. -/
theorem conformalWeight_E6_level_one :
    conformalWeight (CartanMatrix.E 6) 13 (Pi.single 0 1) = 2 / 3 := by
  sorry

/-- §2.2, Check: for `E₇` at level `1` (`κ = 19`), `h_{ω₇} = 3/4`. -/
theorem conformalWeight_E7_level_one :
    conformalWeight (CartanMatrix.E 7) 19 (Pi.single 6 1) = 3 / 4 := by
  sorry

/-- §3.3: the Kac–Peterson `S`-matrix of `sl₂` at level `k`, from the Weyl group `{1, s}`:
`i (2κ)^(-1/2) Σ_w ε(w) exp(−2πi (w(a+1)ω, (b+1)ω)/κ)` with `(ω, ω) = 1/2` and `κ = k + 2`. -/
def kacPetersonS_sl2 (k : ℕ) (a b : Fin (k + 1)) : ℂ :=
  let κ : ℂ := (k : ℂ) + 2
  let x : ℂ := ((a.val : ℂ) + 1) * ((b.val : ℂ) + 1) / 2
  I * ((Real.sqrt (2 * ((k : ℝ) + 2)))⁻¹ : ℝ) *
    (exp (-2 * (Real.pi : ℂ) * I * x / κ) - exp (2 * (Real.pi : ℂ) * I * x / κ))

/-- §3.3, Check: it is the normalized sine matrix of QuantumGroupModularData §4.3. -/
theorem kacPetersonS_sl2_eq (k : ℕ) (a b : Fin (k + 1)) :
    kacPetersonS_sl2 k a b =
      ((Real.sqrt (2 / ((k : ℝ) + 2)) *
        Real.sin (((a.val : ℝ) + 1) * ((b.val : ℝ) + 1) * (Real.pi / ((k : ℝ) + 2)))) : ℂ) := by
  sorry

end

end TauCetiRoadmap.AffineLieAlgebraTensorCategories
