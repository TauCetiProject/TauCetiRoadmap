module

public import TauCeti.Algebra.AlgebraicGroup.MatrixMonoid.SchurAlgebra
public import TauCeti.RepresentationTheory.Symmetric.TensorAction.Basic

/-!
# Schur algebras and modular Schur–Weyl duality

The README is the definitive specification. These suggested signatures give the two
centralizer targets of Layer 0 in the native tensor and Schur bases.
-/

public section

namespace TauCetiRoadmap.ModularSchurWeyl

open TauCeti
open scoped TensorProduct

/-- The dual monomial indexed by `m` acts by the indicator matrix of the pairs of
words whose ordered letter pairs have multiplicities `m`. -/
theorem exists_schurAlgebra_equiv_centralizer (R : Type*) [CommRing R]
    (d n : ℕ) (_hd : 0 < d) :
    ∃ e : SchurAlgebra R (Fin d) n ≃ₐ[R]
        Subalgebra.centralizer R
          ((permTensorActionAlgHom R d n).range : Set (Module.End R (⨂[R] _ : Fin n, Fin d → R))),
      ∀ (m : {s : (Fin d × Fin d) →₀ ℕ // s.degree = n}) (I J : Fin n → Fin d),
        (tensorPowerBasis R d n).repr
            ((e (SchurAlgebra.basis R (Fin d) n m)).val (tensorPowerBasis R d n J)) I =
          if m.val = ∑ t, Finsupp.single (I t, J t) 1 then 1 else 0 := sorry

/-- Over every field the commutant of this Schur action is the image of the
group algebra. Inversion identifies the native left place action with the
right one used in the README, so their images coincide. -/
theorem centralizer_centralizer_range_permTensorActionAlgHom (k : Type*) [Field k]
    (d n : ℕ) (_hd : 0 < d) :
    Subalgebra.centralizer k
        (Subalgebra.centralizer k
          ((permTensorActionAlgHom k d n).range : Set (Module.End k (⨂[k] _ : Fin n, Fin d → k))) :
          Set (Module.End k (⨂[k] _ : Fin n, Fin d → k))) =
      (permTensorActionAlgHom k d n).range := sorry

end TauCetiRoadmap.ModularSchurWeyl
