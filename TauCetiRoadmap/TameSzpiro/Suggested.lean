import TauCeti.AlgebraicGeometry.EllipticCurve.TateAlgorithm.Reduction.Symbol

/-!
# Tame reduction and primitive radicals

**The definitive document is `README.md`.** This file suggests Lean forms for selected
milestones. The examples and arithmetic lemmas cover only part of the roadmap.
The correspondence with the output of Tate's algorithm is a separate target in §1.2.
-/

namespace TauCeti.ReductionSymbol

/-- Order of the minimal discriminant away from 2 and 3. -/
def tameDiscriminantOrder : ReductionSymbol → ℕ
  | .I n => n
  | .II => 2
  | .III => 3
  | .IV => 4
  | .IStar n => n + 6
  | .IVStar => 8
  | .IIIStar => 9
  | .IIStar => 10

/-- Order of the positive gcd of the cubed and squared invariants. -/
def tameGcdOrder : ReductionSymbol → ℕ
  | .I _ => 0
  | .IStar _ => 6
  | s => s.tameDiscriminantOrder

/-- Exponent remaining after the cube and square contributions to the primitive radical. -/
def tameRadicalWeight : ReductionSymbol → ℕ
  | .I 0 | .IStar 0 => 0
  | .I (_ + 1) | .IStar (_ + 1) => 6
  | .II | .IVStar => 4
  | .III | .IIIStar => 3
  | .IV | .IIStar => 2

/-- Numerical test with `x = |c₄|` and `d = ord_p(Δ)` on a minimal equation at `p ≥ 5`. -/
def tameInvariantTest (s : ReductionSymbol) (p x d : ℕ) : Prop :=
  d = s.tameDiscriminantOrder ∧
    match s with
    | .I 0 => True
    | .I (_ + 1) => ¬ p ∣ x
    | .II | .III | .IV | .IStar 0 => p ∣ x
    | .IStar (_ + 1) => p ∣ x ∧ ¬ p ^ 3 ∣ x
    | .IVStar | .IIIStar | .IIStar => p ^ 3 ∣ x

theorem tameGcdOrder_le_discriminantOrder (s : ReductionSymbol) :
    s.tameGcdOrder ≤ s.tameDiscriminantOrder := by
  cases s <;> simp [tameGcdOrder, tameDiscriminantOrder]

theorem tameGcdOrder_add_tameRadicalWeight (s : ReductionSymbol) :
    s.tameGcdOrder + s.tameRadicalWeight =
      match s with
      | .I 0 => 0
      | .I _ | .II | .III | .IV | .IStar 0 => 6
      | .IStar _ | .IVStar | .IIIStar | .IIStar => 12 := by
  cases s with
  | I n => cases n <;> rfl
  | IStar n => cases n <;> rfl
  | _ => rfl

/-- Here `a` and `b` are orders of the nonzero cube and square. If one order
strictly exceeds that of their gcd, the difference has exactly the gcd order. -/
theorem tame_primitive_radical_bound (s : ReductionSymbol) (a b : ℕ)
    (ha : 3 ∣ a) (hb : 2 ∣ b) (hg : min a b = s.tameGcdOrder)
    (he : s.tameGcdOrder < s.tameDiscriminantOrder → a = b) :
    (if a = s.tameGcdOrder ∧ b = s.tameGcdOrder ∧
        s.tameDiscriminantOrder = s.tameGcdOrder then 0 else 6 : ℕ) +
      5 * s.tameGcdOrder ≤ 2 * a + 3 * b + s.tameRadicalWeight := by
  split <;> rename_i h
  all_goals
    cases s
    case' I n => cases n
    case' IStar n => cases n
    all_goals
      simp only [tameGcdOrder, tameDiscriminantOrder, tameRadicalWeight, and_true] at hg he h ⊢
      omega

example : (IStar 0).tameRadicalWeight = 0 := rfl
example : (IStar 2).tameRadicalWeight = 6 := rfl
example : IVStar.tameRadicalWeight = 4 := rfl
example : (IStar 2).tameInvariantTest 5 25 8 := by
  simp [tameInvariantTest, tameDiscriminantOrder]
example : ¬ IVStar.tameInvariantTest 5 25 8 := by
  simp [tameInvariantTest, tameDiscriminantOrder]
example : IVStar.tameInvariantTest 5 0 8 := by
  simp [tameInvariantTest, tameDiscriminantOrder]

end TauCeti.ReductionSymbol
