import Mathlib
import TauCeti.RingTheory.MvPolynomial.Finrank
import TauCeti.RingTheory.MvPolynomial.LineRestriction

/-!
# Polynomial partitioning and incidences: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need; every definition has a real body. The README's API lists, its counts
for lines and circles against a zero set, and its Checks are not restated.

Points of `ℝⁿ` are functions `Fin n → ℝ`, polynomials are Mathlib's `MvPolynomial (Fin n) ℝ`, and
measures take values in `ℝ≥0∞`, so "at most half" is written `2 * μ A ≤ μ univ`. The plane of
Layer 3 is `EuclideanSpace ℝ (Fin 2)`.
-/

noncomputable section

open MvPolynomial MeasureTheory

namespace TauCetiRoadmap.PolynomialPartitioningAndIncidences

/-! ## Layer 1: sign sets, bisection and the polynomial ham sandwich theorem -/

/-- 1.1 The set where a real polynomial is positive. -/
def posSet {n : ℕ} (f : MvPolynomial (Fin n) ℝ) : Set (Fin n → ℝ) := {x | 0 < eval x f}

/-- 1.1 The set where a real polynomial is negative. -/
def negSet {n : ℕ} (f : MvPolynomial (Fin n) ℝ) : Set (Fin n → ℝ) := {x | eval x f < 0}

/-- 1.1 The zero set of a real polynomial. -/
def zeroSet {n : ℕ} (f : MvPolynomial (Fin n) ℝ) : Set (Fin n → ℝ) := {x | eval x f = 0}

/-- 1.1 The zero set of a nonzero real polynomial has Lebesgue measure zero. -/
theorem volume_zeroSet {n : ℕ} {f : MvPolynomial (Fin n) ℝ} (hf : f ≠ 0) :
    volume (zeroSet f) = 0 := by
  sorry

/-- 1.2 A polynomial bisects a measure when each open side carries at most half of it. -/
def Bisects {n : ℕ} (f : MvPolynomial (Fin n) ℝ) (μ : Measure (Fin n → ℝ)) : Prop :=
  2 * μ (posSet f) ≤ μ Set.univ ∧ 2 * μ (negSet f) ≤ μ Set.univ

/-- 1.2 A polynomial bisects a finite set when each open side holds at most half of its
points. -/
def BisectsFinset {n : ℕ} (f : MvPolynomial (Fin n) ℝ) (S : Finset (Fin n → ℝ)) : Prop :=
  2 * (S.filter fun x => 0 < eval x f).card ≤ S.card ∧
    2 * (S.filter fun x => eval x f < 0).card ≤ S.card

/-- 1.3 The polynomial ham sandwich theorem for measures that vanish on hypersurfaces: fewer than
`(n + D choose n)` such finite measures have equal mass on the two open sides of one nonzero
polynomial of degree at most `D`. -/
theorem exists_polynomial_measure_posSet_eq_measure_negSet {n m D : ℕ}
    (hm : m < (n + D).choose n) (μ : Fin m → Measure (Fin n → ℝ)) [∀ i, IsFiniteMeasure (μ i)]
    (hμ : ∀ i, ∀ g : MvPolynomial (Fin n) ℝ, g ≠ 0 → g.totalDegree ≤ D → μ i (zeroSet g) = 0) :
    ∃ f : MvPolynomial (Fin n) ℝ, f ≠ 0 ∧ f.totalDegree ≤ D ∧
      ∀ i, μ i (posSet f) = μ i (negSet f) := by
  sorry

/-- 1.4 The polynomial ham sandwich theorem for arbitrary finite measures. -/
theorem exists_bisecting_polynomial {n m D : ℕ} (hm : m < (n + D).choose n)
    (μ : Fin m → Measure (Fin n → ℝ)) [∀ i, IsFiniteMeasure (μ i)] :
    ∃ f : MvPolynomial (Fin n) ℝ, f ≠ 0 ∧ f.totalDegree ≤ D ∧ ∀ i, Bisects f (μ i) := by
  sorry

/-- 1.4 The polynomial ham sandwich theorem for finite sets. -/
theorem exists_bisecting_polynomial_finset {n m D : ℕ} (hm : m < (n + D).choose n)
    (S : Fin m → Finset (Fin n → ℝ)) :
    ∃ f : MvPolynomial (Fin n) ℝ, f ≠ 0 ∧ f.totalDegree ≤ D ∧ ∀ i, BisectsFinset f (S i) := by
  sorry

/-! ## Layer 2: polynomial partitioning -/

/-- 2.1 The sign class of a sign vector for a family of polynomials: the points where the `j`-th
polynomial is positive if `σ j` is `true` and negative otherwise. -/
def signClass {n J : ℕ} (f : Fin J → MvPolynomial (Fin n) ℝ) (σ : Fin J → Bool) :
    Set (Fin n → ℝ) :=
  {x | ∀ j, if σ j then 0 < eval x (f j) else eval x (f j) < 0}

/-- 2.2 The partitioning theorem: `J` nonzero polynomials with sum of degrees at most
`2 n² 2^(J/n)` all of whose `2^J` sign classes have measure at most `μ univ / 2^J`. -/
theorem exists_partitioning_polynomials {n : ℕ} (hn : 0 < n) (J : ℕ)
    (μ : Measure (Fin n → ℝ)) [IsFiniteMeasure μ] :
    ∃ f : Fin J → MvPolynomial (Fin n) ℝ, (∀ j, f j ≠ 0) ∧
      ((∑ j, (f j).totalDegree : ℕ) : ℝ) ≤ 2 * (n : ℝ) ^ 2 * (2 : ℝ) ^ ((J : ℝ) / n) ∧
      ∀ σ, 2 ^ J * μ (signClass f σ) ≤ μ Set.univ := by
  sorry

/-- 2.2 The partitioning theorem for a finite set. -/
theorem exists_partitioning_polynomials_finset {n : ℕ} (hn : 0 < n) (J : ℕ)
    (S : Finset (Fin n → ℝ)) :
    ∃ f : Fin J → MvPolynomial (Fin n) ℝ, (∀ j, f j ≠ 0) ∧
      ((∑ j, (f j).totalDegree : ℕ) : ℝ) ≤ 2 * (n : ℝ) ^ 2 * (2 : ℝ) ^ ((J : ℝ) / n) ∧
      ∀ σ, 2 ^ J * Set.ncard {x | x ∈ S ∧ x ∈ signClass f σ} ≤ S.card := by
  sorry

/-- 2.3 Partitioning with a prescribed bound `D ≥ 1` on the sum of the degrees. -/
theorem exists_partitioning_polynomials_of_degree {n : ℕ} (hn : 0 < n)
    (μ : Measure (Fin n → ℝ)) [IsFiniteMeasure μ] (D : ℝ) (hD : 1 ≤ D) :
    ∃ (J : ℕ) (f : Fin J → MvPolynomial (Fin n) ℝ), (∀ j, f j ≠ 0) ∧
      ((∑ j, (f j).totalDegree : ℕ) : ℝ) ≤ D ∧
      ∀ σ, μ (signClass f σ) ≤
        ENNReal.ofReal (2 * (2 * (n : ℝ) ^ 2) ^ n * D⁻¹ ^ n) * μ Set.univ := by
  sorry

/-! ## Layer 3: incidences of points with lines and circles -/

/-- 3.1 The number of incidences between a finite set of points and a finite family of sets. -/
def incidences {α : Type*} (P : Finset α) (Γ : Finset (Set α)) : ℕ :=
  Set.ncard {x : α × Set α | x.1 ∈ P ∧ x.2 ∈ Γ ∧ x.1 ∈ x.2}

/-- 3.1 A family of sets has `k` degrees of freedom with multiplicity `s`: two distinct members
share at most `s` points, and at most `s` members contain any given `k` points. -/
def HasDegreesOfFreedom {α : Type*} (Γ : Finset (Set α)) (k s : ℕ) : Prop :=
  (∀ γ ∈ Γ, ∀ γ' ∈ Γ, γ ≠ γ' → (γ ∩ γ').Finite ∧ (γ ∩ γ').ncard ≤ s) ∧
    ∀ T : Finset α, T.card = k → Set.ncard {γ : Set α | γ ∈ Γ ∧ (T : Set α) ⊆ γ} ≤ s

/-- 3.1 The first elementary bound. -/
theorem incidences_le_card_add_mul_sq {α : Type*} (P : Finset α) (Γ : Finset (Set α)) (k s : ℕ)
    (h : HasDegreesOfFreedom Γ k s) : incidences P Γ ≤ P.card + s * Γ.card ^ 2 := by
  sorry

/-- 3.1 The second elementary bound. -/
theorem incidences_le_mul_card_add_mul_pow {α : Type*} (P : Finset α) (Γ : Finset (Set α))
    (k s : ℕ) (hk : 1 ≤ k) (h : HasDegreesOfFreedom Γ k s) :
    incidences P Γ ≤ (k - 1) * Γ.card + s * P.card ^ k := by
  sorry

/-- The plane of Layer 3. -/
abbrev Plane : Type := EuclideanSpace ℝ (Fin 2)

/-- 3.2 A subset of the plane that is a line or a circle of positive radius. -/
def IsLineOrCircle (γ : Set Plane) : Prop :=
  (∃ L : AffineSubspace ℝ Plane, Module.finrank ℝ L.direction = 1 ∧ γ = (L : Set Plane)) ∨
    ∃ (c : Plane) (r : ℝ), 0 < r ∧ γ = Metric.sphere c r

/-- 3.2 The incidence theorem for families of lines and circles with `k` degrees of freedom. -/
theorem incidences_le_of_hasDegreesOfFreedom (k s : ℕ) (hk : 2 ≤ k) (hs : 1 ≤ s) :
    ∃ C : ℝ, ∀ (P : Finset Plane) (Γ : Finset (Set Plane)),
      (∀ γ ∈ Γ, IsLineOrCircle γ) → HasDegreesOfFreedom Γ k s →
      (incidences P Γ : ℝ) ≤
        C * ((P.card : ℝ) ^ ((k : ℝ) / (2 * k - 1)) *
            (Γ.card : ℝ) ^ ((2 * k - 2 : ℝ) / (2 * k - 1)) + P.card + Γ.card) := by
  sorry

/-- 3.3 A set of points each lying on at least `r ≥ 2` members of such a family is small. -/
theorem card_le_of_forall_rich (k s : ℕ) (hk : 2 ≤ k) (hs : 1 ≤ s) :
    ∃ C : ℝ, ∀ (P : Finset Plane) (Γ : Finset (Set Plane)) (r : ℕ), 2 ≤ r →
      (∀ γ ∈ Γ, IsLineOrCircle γ) → HasDegreesOfFreedom Γ k s →
      (∀ p ∈ P, r ≤ Set.ncard {γ : Set Plane | γ ∈ Γ ∧ p ∈ γ}) →
      (P.card : ℝ) ≤
        C * ((Γ.card : ℝ) ^ 2 / (r : ℝ) ^ ((2 * k - 1 : ℝ) / (k - 1)) + Γ.card / r) := by
  sorry

/-- 3.3 The ordered pairs of points of a finite set at distance one. -/
def unitDistancePairs (P : Finset Plane) : Set (Plane × Plane) :=
  {x | x.1 ∈ P ∧ x.2 ∈ P ∧ dist x.1 x.2 = 1}

/-- 3.3 The unit distance bound. -/
theorem card_unitDistancePairs_le :
    ∃ C : ℝ, ∀ P : Finset Plane,
      ((unitDistancePairs P).ncard : ℝ) ≤ C * (P.card : ℝ) ^ ((4 : ℝ) / 3) := by
  sorry

/-- 3.3 Incidences of points and circles. -/
theorem incidences_circles_le :
    ∃ C : ℝ, ∀ (P : Finset Plane) (Γ : Finset (Set Plane)),
      (∀ γ ∈ Γ, ∃ (c : Plane) (r : ℝ), 0 < r ∧ γ = Metric.sphere c r) →
      (incidences P Γ : ℝ) ≤
        C * ((P.card : ℝ) ^ ((3 : ℝ) / 5) * (Γ.card : ℝ) ^ ((4 : ℝ) / 5) + P.card + Γ.card) := by
  sorry

end TauCetiRoadmap.PolynomialPartitioningAndIncidences
