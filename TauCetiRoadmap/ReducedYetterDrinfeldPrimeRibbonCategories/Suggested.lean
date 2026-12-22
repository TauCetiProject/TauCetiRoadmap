import Mathlib

/-!
# Finite reduced Yetter–Drinfeld doubles and prime ribbon categories: target signatures

These are suggested forms, not an exhaustive checklist. README.md is definitive.

This file states, against the pinned Mathlib and Tau Ceti, the one headline theorem of the
README that is statable there: the dimension `(2n)⁸` of `H(ω,n)` (README §4.3), on the algebra
presented by the generators `HGen` and the relations `HRel` of README §§4.1–4.3. It is a target
with `sorry`, not an established theorem.

The other headline theorems are not statable at the pins, and are not restated here:

- the Nichols algebras, triangular basis and dimension of the linked algebra `U` (§§0.1–0.3),
  its grouplikes and skew-primitive spaces (§2.1) and its quotient classification (§3.2): there
  is no Nichols algebra and no Yetter–Drinfeld module category over a group algebra;
- the finite dual, the double quotient, the inherited R-matrix and factorizability
  (§§1.1–1.4): there is no Drinfeld double carrier;
- the ribbon element and its uniqueness (§2.3): there is no ribbon element carrier;
- the subcategory/Hopf-quotient correspondence and primeness (§§2.2, 3.3): there is no finite
  braided tensor category with a notion of primeness.

The presented algebra below carries no Hopf structure at the pins; constructing it is the target
of README §4.3, after which `G(H) = Γ` and the classification of its Hopf ideals become
statable with Mathlib's `HopfAlgebra` and `Ideal.IsHopfIdeal`.
-/

namespace TauCetiRoadmap.ReducedYetterDrinfeldPrimeRibbonCategories

noncomputable section

/-- Generators of `H(ω,n)`: the group generators `g₁, g₂` of `Γ = C_N × C_N`, the positive
generators `v₁, v₂` and the negative generators `w₁, w₂` (README §§4.1, 4.3), indexed by `Fin 2`. -/
inductive HGen
  | g (i : Fin 2)
  | v (i : Fin 2)
  | w (i : Fin 2)

/-- The exponent matrix `Q` of README §4.1: `qᵢⱼ = χⱼ(gᵢ) = ω ^ Q i j`. -/
def hQ : Fin 2 → Fin 2 → ℤ := ![![-3, 1], ![2, -3]]

/-- The group generator `gᵢ` in the free algebra. -/
def hG (k : Type*) [Field k] (i : Fin 2) : FreeAlgebra k HGen := FreeAlgebra.ι k (HGen.g i)

/-- The positive generator `vᵢ` in the free algebra. -/
def hV (k : Type*) [Field k] (i : Fin 2) : FreeAlgebra k HGen := FreeAlgebra.ι k (HGen.v i)

/-- The negative generator `wᵢ` in the free algebra. -/
def hW (k : Type*) [Field k] (i : Fin 2) : FreeAlgebra k HGen := FreeAlgebra.ι k (HGen.w i)

/-- The positive root vector `b = v₁v₂ − ω v₂v₁` of README §4.2. -/
def hB {k : Type*} [Field k] (ω : k) : FreeAlgebra k HGen :=
  hV k 0 * hV k 1 - ω • (hV k 1 * hV k 0)

/-- The negative root vector `b̄ = w₁w₂ − ω⁻² w₂w₁` of README §4.2. -/
def hB' {k : Type*} [Field k] (ω : k) : FreeAlgebra k HGen :=
  hW k 0 * hW k 1 - (ω⁻¹ ^ 2) • (hW k 1 * hW k 0)

/-- The elements `fᵢgᵢ` of README §4.1, with `f₁ = g₁^(5z) g₂^(−3z)` and
`f₂ = g₁^(3z) g₂^(8z)`; the exponent `−3z` is written `(N − 3) z`, using `g₂ ^ N = 1`. -/
def hPaired (k : Type*) [Field k] (N z : ℕ) : Fin 2 → FreeAlgebra k HGen :=
  ![hG k 0 ^ (5 * z + 1) * hG k 1 ^ ((N - 3) * z), hG k 0 ^ (3 * z) * hG k 1 ^ (8 * z + 1)]

/-- The defining relations of `H(ω,n)` (README §§4.1–4.3), with `N = 2n` and `ℓᵢ = 1`: the
group relations of `Γ`, the conjugation laws `gᵢvⱼgᵢ⁻¹ = qᵢⱼvⱼ` and `gᵢwⱼgᵢ⁻¹ = qᵢⱼ⁻¹wⱼ`, the
mixed relations `vᵢwⱼ − qᵢⱼ⁻¹wⱼvᵢ = δᵢⱼ(fᵢgᵢ − 1)`, and the positive and negative `A₂` Nichols
relations. The relations `ca = ω⁻¹(ac − b)` and `c̄ā = ω²(āc̄ − b̄)` hold by the definitions of
`b` and `b̄`, so they are not listed. -/
inductive HRel {k : Type*} [Field k] (ω : k) (N z : ℕ) :
    FreeAlgebra k HGen → FreeAlgebra k HGen → Prop
  | group_pow (i : Fin 2) : HRel ω N z (hG k i ^ N) 1
  | group_comm : HRel ω N z (hG k 0 * hG k 1) (hG k 1 * hG k 0)
  | conj_pos (i j : Fin 2) : HRel ω N z (hG k i * hV k j) ((ω ^ hQ i j) • (hV k j * hG k i))
  | conj_neg (i j : Fin 2) : HRel ω N z (hG k i * hW k j) ((ω ^ (-hQ i j)) • (hW k j * hG k i))
  | mixed (i j : Fin 2) :
      HRel ω N z (hV k i * hW k j - (ω ^ (-hQ i j)) • (hW k j * hV k i))
        (if i = j then hPaired k N z i - 1 else 0)
  | pos_pow_a : HRel ω N z (hV k 0 ^ N) 0
  | pos_pow_b : HRel ω N z (hB ω ^ N) 0
  | pos_pow_c : HRel ω N z (hV k 1 ^ N) 0
  | pos_ba : HRel ω N z (hB ω * hV k 0) ((ω ^ 2) • (hV k 0 * hB ω))
  | pos_cb : HRel ω N z (hV k 1 * hB ω) ((ω ^ 2) • (hB ω * hV k 1))
  | neg_pow_a : HRel ω N z (hW k 0 ^ N) 0
  | neg_pow_b : HRel ω N z (hB' ω ^ N) 0
  | neg_pow_c : HRel ω N z (hW k 1 ^ N) 0
  | neg_ba : HRel ω N z (hB' ω * hW k 0) (ω⁻¹ • (hW k 0 * hB' ω))
  | neg_cb : HRel ω N z (hW k 1 * hB' ω) (ω⁻¹ • (hB' ω * hW k 1))

/-- README §4.3: for `n ≥ 2` coprime to `21`, `ω` a primitive `2n`-th root of unity and
`7z = 1` in `ZMod (2n)`, the algebra `H(ω,n)` has dimension `(2n)⁸`. -/
theorem finrank_hOmega {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] (ω : k) (n z : ℕ)
    (hn : 2 ≤ n) (hcop : n.Coprime 21) (hω : IsPrimitiveRoot ω (2 * n))
    (hz : (7 * z : ZMod (2 * n)) = 1) :
    Module.finrank k (RingQuot (HRel ω (2 * n) z)) = (2 * n) ^ 8 := by
  sorry

end

end TauCetiRoadmap.ReducedYetterDrinfeldPrimeRibbonCategories
