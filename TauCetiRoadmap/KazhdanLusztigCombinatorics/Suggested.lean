import Mathlib
import TauCeti.GroupTheory.Coxeter.Bruhat.Basic

/-! # Combinatorial Kazhdan–Lusztig polynomials: target signatures

The roadmap is the README. These statements use actual Coxeter systems,
TauCeti Bruhat order, Mathlib `Polynomial.reflect`, and distinguished Boolean
masks. The inverse family has two-sided signed convolution conditions,
existence/uniqueness, constant coefficient and coefficient-support targets.
Interval finiteness is needed for the finite-support convolution proof.
The increasing-path formula additionally needs the positive-root/reflection
order and directed-path carriers of README §2.3. The lattice-path formula
also needs the composition and Ψ/Υ polynomial constructions of §3.2.
Those carriers are not defined here. Every `sorry` is an unproved target.
-/

namespace TauCetiRoadmap.KazhdanLusztigCombinatorics
noncomputable section
variable {B W : Type*} [Group W] {M : CoxeterMatrix B}

/-- The defining R-polynomial recurrence, with right descents. -/
def RConditions (cs : CoxeterSystem M W) (R : W → W → Polynomial ℤ) : Prop := by
  classical
  exact (∀ u v, ¬ cs.BruhatLE u v → R u v = 0) ∧
    (∀ u, R u u = 1) ∧
    (∀ u v i, cs.IsRightDescent v i →
      R u v = if cs.IsRightDescent u i then R (u * cs.simple i) (v * cs.simple i)
        else Polynomial.X * R (u * cs.simple i) (v * cs.simple i) +
          (Polynomial.X - 1) * R u (v * cs.simple i))

/-- Interval convolution; Bruhat local finiteness supplies finite support. -/
def intervalConvolution (cs : CoxeterSystem M W)
    (R P : W → W → Polynomial ℤ) (u v : W) : Polynomial ℤ := by
  classical
  exact ∑ᶠ a : W, if cs.BruhatLE u a ∧ cs.BruhatLE a v then R u a * P a v else 0

/-- Support, diagonal, strict half-degree bound and the reciprocal identity. -/
def PConditions (cs : CoxeterSystem M W)
    (R P : W → W → Polynomial ℤ) : Prop :=
  (∀ u v, ¬ cs.BruhatLE u v → P u v = 0) ∧
  (∀ u, P u u = 1) ∧
  (∀ u v, cs.BruhatLE u v → u ≠ v →
    2 * (P u v).natDegree < cs.length v - cs.length u) ∧
  (∀ u v, cs.BruhatLE u v →
    Polynomial.reflect (cs.length v - cs.length u) (P u v) = intervalConvolution cs R P u v)

/-- Every Bruhat interval is finite, even in an infinite Coxeter group. -/
theorem interval_finite (cs : CoxeterSystem M W) (u v : W) :
    Set.Finite {a : W | cs.BruhatLE u a ∧ cs.BruhatLE a v} := by
  sorry

/-- Existence includes consistency across different right-descent choices. -/
theorem exists_unique_R (cs : CoxeterSystem M W) :
    ∃! R : W → W → Polynomial ℤ, RConditions cs R := by
  sorry

/-- The combinatorial KL family is characterized without representation theory. -/
theorem exists_unique_P (cs : CoxeterSystem M W)
    (R : W → W → Polynomial ℤ) (hR : RConditions cs R) :
    ∃! P : W → W → Polynomial ℤ, PConditions cs R P := by
  sorry

/-- The constant coefficient is one on every nonempty comparable interval. -/
theorem P_constant (cs : CoxeterSystem M W) (R P : W → W → Polynomial ℤ)
    (hR : RConditions cs R) (hP : PConditions cs R P)
    (u v : W) (huv : cs.BruhatLE u v) : (P u v).coeff 0 = 1 := by
  sorry


/-- The tilde-R family has natural coefficients and its right-descent recursion. -/
def RtConditions (cs : CoxeterSystem M W) (Rt : W → W → Polynomial ℕ) : Prop := by
  classical
  exact (∀ u v, ¬ cs.BruhatLE u v → Rt u v = 0) ∧
    (∀ u, Rt u u = 1) ∧
    (∀ u v i, cs.IsRightDescent v i →
      Rt u v = if cs.IsRightDescent u i then Rt (u * cs.simple i) (v * cs.simple i)
        else Rt (u * cs.simple i) (v * cs.simple i) +
          Polynomial.X * Rt u (v * cs.simple i))

/-- Both existence and uniqueness of the natural-coefficient tilde-R family. -/
theorem exists_unique_Rt (cs : CoxeterSystem M W) :
    ∃! Rt : W → W → Polynomial ℕ, RtConditions cs Rt := by
  sorry

/-- The word is stored last letter first; its reverse is read left to right. -/
def maskProd (cs : CoxeterSystem M W) : List B → List Bool → W
  | [], [] => 1
  | i :: ω, b :: m => maskProd cs ω m * (if b then cs.simple i else 1)
  | _, _ => 1

/-- An omitted reflection must not be a descent of the preceding product. -/
def Distinguished (cs : CoxeterSystem M W) : List B → List Bool → Prop
  | [], [] => True
  | i :: ω, b :: m => Distinguished cs ω m ∧
      (b = false → ¬ cs.IsRightDescent (maskProd cs ω m) i)
  | _, _ => False

/-- Deodhar's distinguished-subexpression formula on actual Boolean masks. -/
theorem deodhar (cs : CoxeterSystem M W) (Rt : W → W → Polynomial ℕ)
    (h : RtConditions cs Rt) (ω : List B) (hω : cs.IsReduced ω.reverse) (u : W) :
    Rt u (cs.wordProd ω.reverse) =
      ∑ᶠ m : {m : List Bool // m.length = ω.length ∧
        Distinguished cs ω m ∧ maskProd cs ω m = u},
        Polynomial.X ^ (m.1.count false) := by
  sorry


/-- Bruhat support and both signed inverse-KL interval convolution identities. -/
def QConditions (cs : CoxeterSystem M W) (P Q : W → W → Polynomial ℤ) : Prop := by
  classical
  exact (∀ u v, ¬ cs.BruhatLE u v → Q u v = 0) ∧
    (∀ u v, cs.BruhatLE u v → intervalConvolution cs
      (fun a b => (-1) ^ (cs.length b - cs.length a) * P a b) Q u v =
        if u = v then 1 else 0) ∧
    (∀ u v, cs.BruhatLE u v → intervalConvolution cs Q
      (fun a b => (-1) ^ (cs.length b - cs.length a) * P a b) u v =
        if u = v then 1 else 0)

/-- The signed inverse family is uniquely determined on every finite Bruhat interval. -/
theorem exists_unique_Q (cs : CoxeterSystem M W) (R P : W → W → Polynomial ℤ)
    (hR : RConditions cs R) (hP : PConditions cs R P) :
    ∃! Q : W → W → Polynomial ℤ, QConditions cs P Q := by
  sorry

/-- Eulerian Bruhat inversion gives constant coefficient one on comparable pairs. -/
theorem Q_constant (cs : CoxeterSystem M W) (R P Q : W → W → Polynomial ℤ)
    (hR : RConditions cs R) (hP : PConditions cs R P) (hQ : QConditions cs P Q)
    (u v : W) (huv : cs.BruhatLE u v) : (Q u v).coeff 0 = 1 := by
  sorry

/-- Off the diagonal the inverse family has the strict half-degree coefficient bound. -/
theorem Q_coeff_eq_zero (cs : CoxeterSystem M W) (R P Q : W → W → Polynomial ℤ)
    (hR : RConditions cs R) (hP : PConditions cs R P) (hQ : QConditions cs P Q)
    (u v : W) (huv : cs.BruhatLE u v) (hne : u ≠ v) (i : ℕ)
    (hi : cs.length v - cs.length u ≤ 2 * i) : (Q u v).coeff i = 0 := by
  sorry
end
end TauCetiRoadmap.KazhdanLusztigCombinatorics
