import Mathlib

/-! # Matroid intersection cohomology: augmented quotient interfaces

README §1.1 constructs this actual rational augmented quotient and its
monomial-degree spans. The square-zero, above-rank vanishing and degree-d
pairing targets below are statable on the pinned native Matroid carriers.
They do not assume the Hodge package to define the ring. The recursively
constructed IH/IHcircle/ordinary companion modules, their complete joint
induction, and the same-EPW coefficient identities of README §§2–3 need
those module and polynomial carriers and remain README targets.
Every theorem body containing `sorry` is an unproved specification.
-/
namespace TauCetiRoadmap.MatroidIntersectionCohomology
noncomputable section
open scoped BigOperators
variable {E : Type*} [Fintype E]

/-- Proper flats, with the empty flat included whenever it is proper. -/
def ProperFlat (M : Matroid E) :=
  {F : Set E // M.IsFlat F ∧ F ≠ M.E}

instance (M : Matroid E) : Fintype (ProperFlat M) := by
  classical
  unfold ProperFlat
  infer_instance

/-- Element variables index the actual ground set rather than ambient extras. -/
abbrev GroundElement (M : Matroid E) := {i : E // i ∈ M.E}

/-- The augmented polynomial presentation has both flat and element variables. -/
abbrev AugPolynomial (M : Matroid E) :=
  MvPolynomial (ProperFlat M ⊕ GroundElement M) ℚ

/-- Proper-flat generator in the polynomial presentation. -/
def xPoly (M : Matroid E) (F : ProperFlat M) : AugPolynomial M :=
  MvPolynomial.X (Sum.inl F)

/-- Ground-element generator in the polynomial presentation. -/
def yPoly (M : Matroid E) (i : GroundElement M) : AugPolynomial M :=
  MvPolynomial.X (Sum.inr i)

/-- Linear relation for each ground element. -/
def elementRelation (M : Matroid E) (i : GroundElement M) : AugPolynomial M := by
  classical
  exact yPoly M i - ∑ F : ProperFlat M, if i.1 ∈ F.1 then 0 else xPoly M F

/-- Linear, incomparable-flat and element/nonincident-flat relations. -/
def augmentedIdeal (M : Matroid E) : Ideal (AugPolynomial M) :=
  Ideal.span {p | (∃ i : GroundElement M, p = elementRelation M i) ∨
    (∃ F G : ProperFlat M, ¬ F.1 ⊆ G.1 ∧ ¬ G.1 ⊆ F.1 ∧
      p = xPoly M F * xPoly M G) ∨
    (∃ (i : GroundElement M) (F : ProperFlat M), i.1 ∉ F.1 ∧
      p = yPoly M i * xPoly M F)}

/-- The same augmented Chow ring C(M) of README §1.1. -/
abbrev AugChow (M : Matroid E) := AugPolynomial M ⧸ augmentedIdeal M

/-- Element class in the actual quotient. -/
def yClass (M : Matroid E) (i : GroundElement M) : AugChow M :=
  Ideal.Quotient.mk (augmentedIdeal M) (yPoly M i)

/-- Span of the degree-q monomial classes, including q=0. -/
def piece (M : Matroid E) (q : ℕ) : Submodule ℚ (AugChow M) :=
  Submodule.span ℚ {a | ∃ m : (ProperFlat M ⊕ GroundElement M) →₀ ℕ,
    m.sum (fun _ n => n) = q ∧ a = Ideal.Quotient.mk (augmentedIdeal M)
      (MvPolynomial.monomial m (1 : ℚ))}

/-- Ground-element square-zero relation for every finite loopless matroid. -/
theorem yClass_sq_zero (M : Matroid E)
    (hM : ∀ i ∈ M.E, ¬ M.IsLoop i) (i : GroundElement M) :
    yClass M i ^ 2 = 0 := by
  sorry

/-- The actual augmented ring has no homogeneous component above its rank. -/
theorem piece_eq_bot_above_rank (M : Matroid E) (d q : ℕ)
    (hM : ∀ i ∈ M.E, ¬ M.IsLoop i) (hd : M.eRank = (d : ℕ∞))
    (hq : d < q) : piece M q = ⊥ := by
  sorry

/-- Degree-d perfect pairing on the concrete quotient, including rank zero.
The normalized top-degree construction is the stronger README §1.1 target. -/
theorem augmented_poincare_duality (M : Matroid E) (d : ℕ)
    (hM : ∀ i ∈ M.E, ¬ M.IsLoop i) (hd : M.eRank = (d : ℕ∞)) :
    (∀ q, FiniteDimensional ℚ (piece M q)) ∧
    ∃ deg : AugChow M →ₗ[ℚ] ℚ,
      (∀ q, q ≠ d → ∀ a ∈ piece M q, deg a = 0) ∧
      ∀ q, q ≤ d → ∀ a ∈ piece M q, a ≠ 0 →
        ∃ b ∈ piece M (d - q), deg (a * b) ≠ 0 := by
  sorry

end
end TauCetiRoadmap.MatroidIntersectionCohomology
