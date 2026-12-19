import TauCeti.LinearAlgebra.FiniteBilinearModule.Quadratic.Quotient
import TauCeti.LinearAlgebra.FiniteBilinearModule.Metabolic
import TauCeti.LinearAlgebra.FiniteBilinearModule.GaussSum

/-!
# Finite quadratic-module Witt theory: target signatures

The README is the specification. The Witt relation below uses the native
quadratic isotropy, orthogonal quotient and actual isometry carriers.
The anisotropic-representative comparison, transitivity and metabolic
criterion are admitted proof targets on nondegenerate forms.
The quotient group and its map to `ZMod 8` remain README targets: their
construction requires the relation and compatibility proofs first.
The metric-group comparison of 2.2 additionally needs the multiplicative
`kˣ`-valued metric-group carrier and torsion-root dictionary.
No categorical Witt carrier is invented here.
-/

namespace TauCetiRoadmap.FiniteQuadraticModuleWittTheory

open TauCeti TauCeti.FiniteQuadraticModule

universe u v w

/-- README 1.1; DGNO §A.7.1 and Lemma A.32: isometric isotropic reductions. -/
def WittEquivalent (A : FiniteQuadraticModule.{u})
    (B : FiniteQuadraticModule.{v}) : Prop :=
  ∃ (H : AddSubgroup A) (hH : A.IsIsotropic H)
    (K : AddSubgroup B) (hK : B.IsIsotropic K),
    Nonempty (Isometry (A.orthogonalQuotient H hH) (B.orthogonalQuotient K hK))

/-- README 0.1; DGNO Lemma A.31: the two anisotropic reductions are isometric.
Maximality refers to quadratic-isotropic subgroups, not merely bilinear isotropy. -/
theorem maximal_isotropic_quotients_isometric (A : FiniteQuadraticModule.{u})
    (hA : A.IsNondegenerate) (H K : AddSubgroup A)
    (hH : A.IsIsotropic H) (hK : A.IsIsotropic K)
    (hHmax : ∀ L : AddSubgroup A, A.IsIsotropic L → H ≤ L → L = H)
    (hKmax : ∀ L : AddSubgroup A, A.IsIsotropic L → K ≤ L → L = K) :
    Nonempty (Isometry (A.orthogonalQuotient H hH) (A.orthogonalQuotient K hK)) := by
  sorry

/-- README 1.1; DGNO Lemmas A.31–A.32: transitivity across independent universes. -/
theorem wittEquivalent_trans (A : FiniteQuadraticModule.{u})
    (B : FiniteQuadraticModule.{v}) (C : FiniteQuadraticModule.{w})
    (hA : A.IsNondegenerate) (hB : B.IsNondegenerate) (hC : C.IsNondegenerate)
    (hAB : WittEquivalent A B) (hBC : WittEquivalent B C) :
    WittEquivalent A C := by
  sorry

/-- README 1.1; derived from DGNO §A.7.1, Remark A.34 and the proof of
Lemma A.35: the metabolic criterion is a theorem, not the definition of the
Witt relation. -/
theorem wittEquivalent_iff_isMetabolic (A : FiniteQuadraticModule.{u})
    (B : FiniteQuadraticModule.{v}) (hA : A.IsNondegenerate) (hB : B.IsNondegenerate) :
    WittEquivalent A B ↔ (A.prod B.neg).IsMetabolic := by
  sorry

end TauCetiRoadmap.FiniteQuadraticModuleWittTheory
