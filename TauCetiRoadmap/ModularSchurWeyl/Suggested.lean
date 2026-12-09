module

public import Mathlib
public import TauCeti.Algebra.AlgebraicGroup.MatrixMonoid.SchurAlgebra
public import TauCeti.RepresentationTheory.Symmetric.Symmetrizer
public import TauCeti.RepresentationTheory.Symmetric.TensorAction.Basic

/-!
# Schur algebras and modular Schur–Weyl duality

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here give Lean forms for headline targets; discharging them finishes neither a
layer nor the roadmap.

Both centralizer statements use arbitrary commutative rings. Layer 0 identifies the Schur
action in the word basis. Layer 3 describes the kernel in the signed Murphy basis and
completes the reverse commutant for `d < n`. The dimension `d` comes before the tensor
degree `n` in Tau Ceti's `permTensorActionAlgHom`.

Layer 2 sends the induced and Weyl modules to the row Specht module and its dual over every
field when `n ≤ d`. In positive characteristic it sends a simple of restricted weight to
the corresponding lower-labelled simple and kills the other simples. Stating these images
and their decomposition multiplicities in Lean requires the polynomial highest-weight
family of ReductiveGroups §§10B and 10D and the lower labels of SymmetricGroupBlocks §1.5.
These supplier targets provide the labelled modules for `TauCeti.jordanHolderMultiplicity`.
-/

public section

namespace TauCetiRoadmap.ModularSchurWeyl

open TauCeti
open scoped TensorProduct

/-- The dual monomial indexed by `m` acts by the indicator matrix of the pairs of
words whose ordered letter pairs have multiplicities `m`. -/
theorem exists_schurAlgebra_equiv_centralizer (R : Type*) [CommRing R] (d n : ℕ) :
    ∃ e : SchurAlgebra R (Fin d) n ≃ₐ[R]
        Subalgebra.centralizer R
          ((permTensorActionAlgHom R d n).range : Set (Module.End R (⨂[R] _ : Fin n, Fin d → R))),
      ∀ (m : {s : (Fin d × Fin d) →₀ ℕ // s.degree = n}) (I J : Fin n → Fin d),
        (tensorPowerBasis R d n).repr
            ((e (SchurAlgebra.basis R (Fin d) n m)).val (tensorPowerBasis R d n J)) I =
          if m.val = ∑ t, Finsupp.single (I t, J t) 1 then 1 else 0 := sorry

/-- The commutant of the Schur action over a commutative ring is the image of the
group algebra. Inversion identifies the native left place image with the right place image. -/
theorem centralizer_centralizer_range_permTensorActionAlgHom (R : Type*) [CommRing R]
    (d n : ℕ) :
    Subalgebra.centralizer R
        (Subalgebra.centralizer R
          ((permTensorActionAlgHom R d n).range : Set (Module.End R (⨂[R] _ : Fin n, Fin d → R))) :
          Set (Module.End R (⨂[R] _ : Fin n, Fin d → R))) =
      (permTensorActionAlgHom R d n).range := sorry

/-- Murphy's signed element at parameter one. Each relabelling carries the given
tableau to the row-reading tableau, in Mathlib's permutation convention. -/
noncomputable def signedMurphyElement (R : Type*) [CommRing R] {n : ℕ} (μ : n.Partition)
    (s t : StandardYoungTableau (YoungDiagram.ofPartition μ)) :
    MonoidAlgebra R (Equiv.Perm (Fin n)) := by
  classical
  let row := (StandardYoungTableau.rowSuperstandard (YoungDiagram.ofPartition μ)).toTableau
  let relabel (v : StandardYoungTableau (YoungDiagram.ofPartition μ)) :=
    YoungTableau.relabelPerm v.toTableau row
  let signedRow := subgroupCharSum ((Units.coeHom R).comp (signLinearCharacter R _))
    (YoungTableau.rowSubgroup row)
  exact MonoidAlgebra.domCongr R R (finCongr (YoungDiagram.card_ofPartition μ)).permCongrHom
    (MonoidAlgebra.single (relabel s)⁻¹ 1 * signedRow * MonoidAlgebra.single (relabel t) 1)

/-- Härterich's lemma. Inversion swaps the two tableaux, so the same span gives the
kernel of either the left or the right place action. -/
theorem ker_permTensorActionAlgHom_eq_span_signedMurphy (R : Type*) [CommRing R] (d n : ℕ) :
    LinearMap.ker (permTensorActionAlgHom R d n).toLinearMap =
      Submodule.span R {a | ∃ (μ : n.Partition)
        (s t : StandardYoungTableau (YoungDiagram.ofPartition μ)),
        d < (YoungDiagram.ofPartition μ).rowLen 0 ∧ a = signedMurphyElement R μ s t} := sorry

end TauCetiRoadmap.ModularSchurWeyl
