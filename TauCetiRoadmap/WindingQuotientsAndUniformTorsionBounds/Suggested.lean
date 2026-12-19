module

public import Mathlib

/-!
# Winding quotients and uniform torsion bounds: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's theorems on
elliptic curves over number fields against the pinned Mathlib API: Oesterlé's bound for points
of prime order, Merel's bound, the Kamienny–Mazur theorem, Parent's bounds for prime powers, the
explicit bound for the torsion subgroup and Merel's theorem. It also states the estimate for
inverses in intervals modulo a prime power (§4.4) and Oesterlé's matrix with its table (§4.6).

The following are not statable at the pins. Formal immersions and symmetric powers of relative
curves (Layer 0) need relative symmetric powers and relative Jacobians. The property `C(d, p)`,
the winding quotient, Kamienny's criterion and its consequences (Layers 1 to 3 and §§5.1–5.4)
need the integral modular curves `X₀(N)` and `X_H` with their cusps, the modular Jacobians and
their Hecke algebras. The Manin presentation, the chord formula and the intersection formulas
(§§4.1–4.3, 4.5) need the homology of `X₀(N)(ℂ)` relative to the cusps with its Hecke action
and intersection pairing.
-/

@[expose] public section

namespace TauCetiRoadmap.WindingQuotientsAndUniformTorsionBounds

open scoped WeierstrassCurve Classical

/-! ## Layer 4: Manin symbols and independence -/

/-- Inverses in intervals modulo a prime power (§4.4): let `q = p ^ k` with `k ≥ 1`. If
`A = [a, a + m)` and `B = [b, b + n)` are intervals of `{1, …, q − 1}` with
`|A|·|B| ≥ C′ q^{3/2}`, `C′ = 8` for `p` odd and `C′ = 8√2` for `p = 2`, written as
`C′² q³ ≤ (mn)²`, then some `y ∈ A` and `z ∈ B` have `yz ≡ −1` modulo `q`. -/
theorem exists_mul_eq_neg_one_of_intervals (p k : ℕ) (hp : p.Prime) (hk : 1 ≤ k) (a m b n : ℕ)
    (ha : 1 ≤ a) (ham : a + m ≤ p ^ k) (hb : 1 ≤ b) (hbn : b + n ≤ p ^ k)
    (hsize : (if p = 2 then 128 else 64) * (p ^ k) ^ 3 ≤ (m * n) ^ 2) :
    ∃ y ∈ Finset.Ico a (a + m), ∃ z ∈ Finset.Ico b (b + n),
      ((y : ZMod (p ^ k)) * (z : ZMod (p ^ k)) = -1) := by
  sorry

/-- The function `ε_M` of §4.6: `0` on the residues with representative less than `M/2`, and
`1` on the others. -/
def epsilon (M : ℕ) (x : ZMod M) : ℤ :=
  if 2 * x.val < M then 0 else 1

/-- Oesterlé's matrix of §4.6, with rows `n = 1, …, d` and columns `a ∈ (ℤ/M)^×`: the entry
is `ε_M(na) − ε_M(nu/a)`. -/
def oesterleMatrix (M d : ℕ) (u : (ZMod M)ˣ) : Matrix (Fin d) (ZMod M)ˣ ℤ :=
  fun n a => epsilon M (((n : ℕ) + 1 : ℕ) * (a : ZMod M)) -
    epsilon M (((n : ℕ) + 1 : ℕ) * (u : ZMod M) * ((a⁻¹ : (ZMod M)ˣ) : ZMod M))

/-- The pairs `(d, M_d)` of the table of §4.6. -/
def oesterleTable : List (ℕ × ℕ) :=
  [(3, 29), (4, 37), (5, 41), (6, 43), (7, 47), (8, 47), (9, 53), (10, 53), (11, 53), (12, 61),
    (13, 73), (14, 73), (15, 79), (16, 79), (17, 89), (18, 89), (19, 89), (20, 101), (21, 101),
    (22, 109), (23, 109), (24, 109), (25, 127)]

/-- The table of §4.6: for each pair `(d, M_d)` and every unit `u` modulo `M_d`, Oesterlé's
matrix has rank `d` over `𝔽₃`. -/
theorem oesterleMatrix_rank (d M : ℕ) [NeZero M] (h : (d, M) ∈ oesterleTable) (u : (ZMod M)ˣ) :
    ((oesterleMatrix M d u).map (Int.cast : ℤ → ZMod 3)).rank = d := by
  sorry

/-! ## Layer 5: points of prime order -/

/-- The number `P(d) = (3^{d′/2} + 1)²` with `d′ = max(d, 3)` of §§5.5 and 6.4. -/
noncomputable def primeOrderBound (d : ℕ) : ℝ :=
  (3 ^ (((max d 3 : ℕ) : ℝ) / 2) + 1) ^ 2

/-- Oesterlé's bound (§5.5): a point of prime order `p` on an elliptic curve over a number field
of degree at most `d` has `p ≤ (3^{d′/2} + 1)²`, `d′ = max(d, 3)`. -/
theorem oesterle_bound (d : ℕ) (K : Type) [Field K] [NumberField K]
    (hK : Module.finrank ℚ K ≤ d) (E : WeierstrassCurve K) [E.IsElliptic]
    (P : E.toAffine.Point) (p : ℕ) (hp : p.Prime) (hP : addOrderOf P = p) :
    (p : ℝ) ≤ primeOrderBound d := by
  sorry

/-- Over a number field of degree at most three, a point of prime order has order at most `37`
(§5.5). -/
theorem prime_le_thirtySeven (K : Type) [Field K] [NumberField K]
    (hK : Module.finrank ℚ K ≤ 3) (E : WeierstrassCurve K) [E.IsElliptic]
    (P : E.toAffine.Point) (p : ℕ) (hp : p.Prime) (hP : addOrderOf P = p) : p ≤ 37 := by
  sorry

/-- Merel's bound (§5.5): for `d > 1`, a point of prime order `p` over a number field of degree
at most `d` has `p < d^{3d²}`. -/
theorem merel_prime_bound (d : ℕ) (hd : 1 < d) (K : Type) [Field K] [NumberField K]
    (hK : Module.finrank ℚ K ≤ d) (E : WeierstrassCurve K) [E.IsElliptic]
    (P : E.toAffine.Point) (p : ℕ) (hp : p.Prime) (hP : addOrderOf P = p) :
    p < d ^ (3 * d ^ 2) := by
  sorry

/-! ## Layer 6: from prime orders to all torsion -/

/-- The Kamienny–Mazur theorem (§6.2): for a prime `p` and a degree `d` there is `n₀` such that
no elliptic curve over a number field of degree at most `d` has a point of order `p ^ n₀`. -/
theorem primePower_torsion_bounded (p : ℕ) (hp : p.Prime) (d : ℕ) :
    ∃ n₀ : ℕ, ∀ (K : Type) [Field K] [NumberField K], Module.finrank ℚ K ≤ d →
      ∀ (E : WeierstrassCurve K) [E.IsElliptic] (P : E.toAffine.Point),
        addOrderOf P ≠ p ^ n₀ := by
  sorry

/-- Parent's bound `Q_p(d)` of §6.3 for the order of a point of `p`-power order. -/
def parentBound (p d : ℕ) : ℕ :=
  if p = 2 then 129 * (3 ^ d - 1) * (3 * d) ^ 6
  else if p = 3 then 65 * (5 ^ d - 1) * (2 * d) ^ 6
  else 65 * (3 ^ d - 1) * (2 * d) ^ 6

/-- Parent's bound (§6.3): a point of order `p ^ n` on an elliptic curve over a number field of
degree at most `d` has `p ^ n ≤ Q_p(d)`. -/
theorem parent_bound (d : ℕ) (K : Type) [Field K] [NumberField K]
    (hK : Module.finrank ℚ K ≤ d) (E : WeierstrassCurve K) [E.IsElliptic]
    (P : E.toAffine.Point) (p n : ℕ) (hp : p.Prime) (hP : addOrderOf P = p ^ n) :
    p ^ n ≤ parentBound p d := by
  sorry

/-- The explicit bound of §6.4: the torsion subgroup has order at most the product of
`Q_p(d)²` over the primes `p ≤ P(d)`. -/
theorem torsion_card_le (d : ℕ) (K : Type) [Field K] [NumberField K]
    (hK : Module.finrank ℚ K ≤ d) (E : WeierstrassCurve K) [E.IsElliptic] :
    Finite {P : E.toAffine.Point // IsOfFinAddOrder P} ∧
      Nat.card {P : E.toAffine.Point // IsOfFinAddOrder P} ≤
        ∏ p ∈ (Finset.range (⌊primeOrderBound d⌋₊ + 1)).filter Nat.Prime, parentBound p d ^ 2 := by
  sorry

/-- Merel's theorem (§6.5): for every `d ≥ 1` there is a bound for the order of the torsion
subgroup of every elliptic curve over every number field of degree at most `d`. It follows at
once from `torsion_card_le`; §6.5 proves it without Parent's bounds of §6.3, from §5.5 and the
Kamienny–Mazur theorem of §6.2. -/
theorem merel_uniform_boundedness (d : ℕ) (hd : 1 ≤ d) :
    ∃ B : ℕ, ∀ (K : Type) [Field K] [NumberField K], Module.finrank ℚ K ≤ d →
      ∀ (E : WeierstrassCurve K) [E.IsElliptic],
        Finite {P : E.toAffine.Point // IsOfFinAddOrder P} ∧
          Nat.card {P : E.toAffine.Point // IsOfFinAddOrder P} ≤ B := by
  sorry

end TauCetiRoadmap.WindingQuotientsAndUniformTorsionBounds
