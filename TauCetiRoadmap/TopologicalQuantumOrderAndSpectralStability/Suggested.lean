module

import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Data.ZMod.Basic
import TauCeti.Analysis.CStarAlgebra.QuantumSpin.LocalAlgebra

/-!
# Topological quantum order and stability: suggested signatures

The roadmap is README.md; this file is not the roadmap. These suggested
signatures are aids, not an exhaustive checklist, and README.md is definitive.
The full spectral-band signature below uses native periodic cubes, support
inclusions, positive matrices, local/common-kernel projectors and real spectra.
The spectral inclusion, the isolated ground-band count with multiplicity,
and the TQO-2 corollary are admitted construction targets. Dressed
product/commutation identities are proved sanity checks using the native
conjugation automorphism. The quasi-local unitary of Sections 4.1–4.2 uses
the spectral-flow construction specified in OperatorAlgebraDynamics D9.SpectralFlow.
The toric Hamiltonian of Section 5.1 uses the model specified in
FiniteGroupLatticeAnyons. Both constructions are roadmap targets outside
the pinned imports.
-/

open Matrix TauCeti.QuantumSpin

-- Native complex positivity: the quadratic value is real and nonnegative.
open scoped ComplexOrder

namespace TauCetiRoadmap.TopologicalQuantumOrderAndSpectralStability

noncomputable section

section LocalConditions

variable {L S : Type*} [DecidableEq L] [Fintype S] [DecidableEq S]
  {A Λ : Finset L}

/-- README 1.1: scalar action of each actual supported observable on P. -/
def IsLocallyIndistinguishable (hA : A ⊆ Λ)
    (P : Matrix (Λ → S) (Λ → S) ℂ) : Prop :=
  ∀ O : Matrix (A → S) (A → S) ℂ,
    ∃ c : ℂ, P * inclusion hA O * P = c • P

/-- README 1.1: TQO-2 means equality of the reduced-projector kernels.
Q is the actual local ground projector included in the full volume. -/
def ReducedKernelsAgree (hA : A ⊆ Λ)
    (P Q : Matrix (Λ → S) (Λ → S) ℂ) : Prop :=
  LinearMap.ker (partialTrace hA P).mulVecLin =
    LinearMap.ker (partialTrace hA Q).mulVecLin

/-- The source TQO-2 annihilation consequence, on the native support maps. -/
theorem annihilates_local_of_reducedKernelsAgree (hA : A ⊆ Λ)
    (P Q : Matrix (Λ → S) (Λ → S) ℂ)
    (hP : P.PosSemidef) (hQ : Q.PosSemidef)
    (hker : ReducedKernelsAgree hA P Q)
    (O : Matrix (A → S) (A → S) ℂ)
    (hzero : inclusion hA O * P = 0) :
    inclusion hA O * Q = 0 := by
  sorry

end LocalConditions

section Dressed

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- README 4.3: an actual dressed operator, before any locality approximation. -/
def dressed (U : unitary (Matrix ι ι ℂ)) (O : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  Unitary.conjStarAlgAut ℂ (Matrix ι ι ℂ) U O

/-- Sanity check: the native conjugation automorphism transports products. -/
theorem dressed_mul (U : unitary (Matrix ι ι ℂ)) (O R : Matrix ι ι ℂ) :
    dressed U (O * R) = dressed U O * dressed U R := by
  exact map_mul (Unitary.conjStarAlgAut ℂ (Matrix ι ι ℂ) U) O R

/-- Sanity check: native conjugation transports commutation. -/
theorem dressed_commute (U : unitary (Matrix ι ι ℂ))
    (O R : Matrix ι ι ℂ) (h : Commute O R) :
    Commute (dressed U O) (dressed U R) := by
  exact h.map (Unitary.conjStarAlgAut ℂ (Matrix ι ι ℂ) U)

end Dressed

section SpectralBand

open scoped Matrix.Norms.L2Operator

/-- The finite-volume prototype of D9.LiebRobinson's periodic cube,
with corner x and side parameter r. -/
def cube (D L r : ℕ) [NeZero L] (x : Fin D → ZMod L) :
    Finset (Fin D → ZMod L) := by
  classical
  exact Finset.univ.filter fun y => ∀ i, (y i - x i).val < r

/-- Configurations of the local basis on the entire periodic lattice. -/
abbrev FullConfiguration (D L : ℕ) [NeZero L] (S : Type*) :=
  ({x : Fin D → ZMod L // x ∈ (Finset.univ : Finset (Fin D → ZMod L))} → S)

/-- Insert a cube-supported term in the full periodic volume using the native map. -/
def fullTerm {D L : ℕ} [NeZero L] {S : Type*} [Fintype S] [DecidableEq S]
    (r : ℕ) (x : Fin D → ZMod L)
    (O : Matrix (cube D L r x → S) (cube D L r x → S) ℂ) :
    Matrix (FullConfiguration D L S) (FullConfiguration D L S) ℂ :=
  inclusion (Finset.subset_univ _) O

/-- The Hermitian idempotent onto the actual common kernels of terms inside B.
The matrix is in the full volume, including the identity on the complement. -/
def IsLocalGroundProjector {D L : ℕ} [NeZero L] {S : Type*} [Fintype S] [DecidableEq S]
    (G : (x : Fin D → ZMod L) →
      Matrix (cube D L 2 x → S) (cube D L 2 x → S) ℂ)
    (B : Finset (Fin D → ZMod L))
    (P : Matrix (FullConfiguration D L S) (FullConfiguration D L S) ℂ) : Prop :=
  P.IsHermitian ∧ P * P = P ∧
    ∀ v : FullConfiguration D L S → ℂ,
      (∃ w, P *ᵥ w = v) ↔
        ∀ x, cube D L 2 x ⊆ B → fullTerm 2 x (G x) *ᵥ v = 0

/-- README 3.5: uniform constants precede every lattice and Hamiltonian.
The same shift and radius govern the spectrum inclusion and the conditional
ground-band eigenvalue count. The proof is an admitted construction target. -/
theorem spectral_band (D d : ℕ) (μ c g : ℝ)
    (hD : 1 ≤ D) (hd : 1 ≤ d) (hμ : 0 < μ) (hc : 0 < c)
    (hcsmall : c ≤ 1 / 4) (hg : 0 < g) :
    ∃ J₀ c₁ c₂ C p : ℝ, ∃ L₀ : ℕ,
      0 < J₀ ∧ 0 < c₁ ∧ 0 < c₂ ∧ 0 ≤ C ∧ 0 ≤ p ∧ 4 ≤ L₀ ∧
      ∀ (L : ℕ) [NeZero L] (S : Type) [Fintype S] [DecidableEq S] [Nonempty S],
      L₀ ≤ L → Fintype.card S ≤ d →
      ∀ (G : (x : Fin D → ZMod L) →
          Matrix (cube D L 2 x → S) (cube D L 2 x → S) ℂ)
        (V : (r : ℕ) → (x : Fin D → ZMod L) →
          Matrix (cube D L r x → S) (cube D L r x → S) ℂ)
        (P : Matrix (FullConfiguration D L S) (FullConfiguration D L S) ℂ)
        (J : ℝ),
      0 ≤ J → J ≤ J₀ →
      (∀ x, (G x).PosSemidef) →
      (∀ x, (G x * G x - G x).PosSemidef) →
      (∀ x, ‖G x‖ ≤ g) →
      (∀ x y, Commute (fullTerm 2 x (G x)) (fullTerm 2 y (G y))) →
      (∀ r ∈ Finset.Icc 1 L, ∀ x, (V r x).IsHermitian) →
      (∀ r ∈ Finset.Icc 1 L, ∀ x, ‖V r x‖ ≤ J * Real.exp (-μ * r)) →
      IsLocalGroundProjector G Finset.univ P → P ≠ 0 →
      (∀ (r : ℕ), 1 ≤ r → (r : ℝ) ≤ c * L → r + 2 < L →
        ∀ x, IsLocallyIndistinguishable (Finset.subset_univ (cube D L r x)) P) →
      (∀ (r : ℕ), 1 ≤ r → (r : ℝ) ≤ c * L → r + 2 < L → ∀ x,
        ∃ Q : Matrix (FullConfiguration D L S) (FullConfiguration D L S) ℂ,
          IsLocalGroundProjector G (cube D L (r + 2) (x - 1)) Q ∧
          ReducedKernelsAgree (Finset.subset_univ (cube D L r x)) P Q) →
      let H₀ := ∑ x, fullTerm 2 x (G x)
      let H := H₀ + ∑ r ∈ Finset.Icc 1 L, ∑ x, fullTerm r x (V r x)
      let δ := C * (L : ℝ) ^ p * Real.exp (-c₂ * (L : ℝ) ^ (3 / 8 : ℝ))
      ∃ (E : ℝ) (hH : H.IsHermitian),
        (∀ lam ∈ spectrum ℝ H, ∃ k ∈ spectrum ℝ H₀,
          |lam - E - k| ≤ c₁ * J * k + δ) ∧
        (2 * δ < 1 - c₁ * J →
          (Finset.univ.filter fun i => |hH.eigenvalues i - E| ≤ δ).card = P.rank) := by
  sorry

end SpectralBand

end

end TauCetiRoadmap.TopologicalQuantumOrderAndSpectralStability
