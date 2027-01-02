import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.Matrix.Rank
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic

/-!
# Suggested cubic braid-algebra and path-rigidity targets

These signatures are suggested interface aids, not an exhaustive specification.
The README is definitive. The rank targets are §2.3, after spanning in §1.1 and generic modules in §§2.1–2.2;
matrix generation is §3.2.
All theorem proofs are explicitly admitted, and the final projector target is a sanity check.
The B₄ classification of §§2.2 and 4.3 is not prototyped: it needs the regular-module
families and prime-specialization data. The categorical targets of §§5.1–5.2 need the
marked path-decomposition and ribbon Deligne-product interfaces.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

namespace TauCetiRoadmap.CubicBraidAlgebrasAndPathRigidity

open TauCeti

/-- The ordered cubic relators in the native braid-group algebra. -/
inductive CubicRel (R : Type*) [CommRing R] (n : ℕ) (l0 l1 l2 : R) :
    MonoidAlgebra R (BraidGroup n) → MonoidAlgebra R (BraidGroup n) → Prop
  | cubic (i : Fin (n - 1)) : CubicRel R n l0 l1 l2
      ((MonoidAlgebra.of R _ (BraidGroup.sigma i) - algebraMap R _ l0) *
       (MonoidAlgebra.of R _ (BraidGroup.sigma i) - algebraMap R _ l1) *
       (MonoidAlgebra.of R _ (BraidGroup.sigma i) - algebraMap R _ l2)) 0

/-- The algebra of §0.1, with the two-sided cubic relations imposed by `RingQuot`. -/
abbrev CubicQuot (R : Type*) [CommRing R] (n : ℕ) (l0 l1 l2 : R) :=
  RingQuot (CubicRel R n l0 l1 l2)

/-- Marin's three-strand freeness and rank theorem, after ordered-parameter base change. -/
theorem cubicQuot_three_free_finrank (R : Type*) [CommRing R] [Nontrivial R]
    (l0 l1 l2 : Rˣ) :
    Module.Free R (CubicQuot R 3 (l0 : R) l1 l2) ∧
      Module.finrank R (CubicQuot R 3 (l0 : R) l1 l2) = 24 := by
  sorry

/-- Marin's four-strand freeness and rank theorem; repeated parameters are permitted. -/
theorem cubicQuot_four_free_finrank (R : Type*) [CommRing R] [Nontrivial R]
    (l0 l1 l2 : Rˣ) :
    Module.Free R (CubicQuot R 4 (l0 : R) l1 l2) ∧
      Module.finrank R (CubicQuot R 4 (l0 : R) l1 l2) = 648 := by
  sorry

variable {F : Type*} [Field F]

/-- Actual invertible-matrix data for the two-step affine braid action.
The `braid` field is a convenience: conjugating `central` by `A` implies it. -/
structure AB2Data (d : ℕ) where
  A : (Matrix (Fin d) (Fin d) F)ˣ
  T : (Matrix (Fin d) (Fin d) F)ˣ
  delta : Fˣ
  braid : A * T * A * T = T * A * T * A
  central :
    ((A * T * A * T : (Matrix (Fin d) (Fin d) F)ˣ) :
      Matrix (Fin d) (Fin d) F) = (delta : F) • (1 : Matrix (Fin d) (Fin d) F)

/-- Ordered cubic annihilator in the native matrix ring. -/
def cubicValue {d : ℕ} (M : Matrix (Fin d) (Fin d) F)
    (l0 l1 l2 : F) : Matrix (Fin d) (Fin d) F :=
  (M - l0 • 1) * (M - l1 • 1) * (M - l2 • 1)

/-- The l0 projector; the differences are hypotheses of its theorem. -/
def projectorZero {d : ℕ} (M : Matrix (Fin d) (Fin d) F)
    (l0 l1 l2 : F) : Matrix (Fin d) (Fin d) F :=
  ((l0 - l1) * (l0 - l2))⁻¹ • ((M - l1 • 1) * (M - l2 • 1))

/-- The full-matrix generation headline of §3.2, on actual `AB2Data`.
The two denominator families and simple T-spectrum are explicit; no irreducibility
or generation conclusion is hidden in the input data. See [B4] Lemma 3.3 and Theorem 3.4.
The dimension hypothesis is retained to match Lemma 3.3, rather than claimed necessary. -/
theorem AB2Data.adjoin_eq_top {d : ℕ} (hd : 2 ≤ d) (D : AB2Data (F := F) d)
    (x : Fin d → Fˣ) (hx : Function.Injective x)
    (hT : (D.T : Matrix (Fin d) (Fin d) F) = Matrix.diagonal (fun r ↦ (x r : F)))
    (l0 l1 l2 : Fˣ) (h01 : (l0 : F) ≠ l1) (h02 : (l0 : F) ≠ l2)
    (hcubic : cubicValue (D.A : Matrix (Fin d) (Fin d) F) l0 l1 l2 = 0)
    (hrank : (((D.A : Matrix (Fin d) (Fin d) F) - (l1 : F) • 1) *
        ((D.A : Matrix (Fin d) (Fin d) F) - (l2 : F) • 1)).rank = 1)
    (hdenom : ∀ r s, (D.delta : F) + (l1 : F) * l2 * (x r : F) * x s ≠ 0)
    (hexception1 : ∀ r, (D.delta : F) ≠ (l1 : F) ^ 2 * (x r : F) ^ 2)
    (hexception2 : ∀ r, (D.delta : F) ≠ (l2 : F) ^ 2 * (x r : F) ^ 2) :
    Algebra.adjoin F { (D.A : Matrix (Fin d) (Fin d) F),
      (D.T : Matrix (Fin d) (Fin d) F) } = ⊤ := by
  sorry

/-- Sanity check: the cubic annihilator gives an idempotent projector at l0.
The two other roots may coincide; only differences from l0 are inverted. -/
theorem projectorZero_idempotent {d : ℕ}
    (M : Matrix (Fin d) (Fin d) F) (l0 l1 l2 : F)
    (h01 : l0 ≠ l1) (h02 : l0 ≠ l2)
    (hcubic : cubicValue M l0 l1 l2 = 0) :
    projectorZero M l0 l1 l2 * projectorZero M l0 l1 l2 =
      projectorZero M l0 l1 l2 := by
  sorry

end TauCetiRoadmap.CubicBraidAlgebrasAndPathRigidity
