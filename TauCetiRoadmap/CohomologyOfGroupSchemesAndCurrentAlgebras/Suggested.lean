import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.Lie.Abelian
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.Lie.Classical
import Mathlib.Algebra.Lie.Semisimple.Defs
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
import Mathlib.RingTheory.Ideal.Quotient.Operations
import TauCeti.Algebra.AlgebraicGroup.Reductive.Basic
import TauCeti.Algebra.AlgebraicGroup.Representation.Differential
import TauCeti.Algebra.AlgebraicGroup.Unipotent.Basic
import TauCeti.Algebra.Coalgebra.Comodule.Basic

/-!
# Cohomology of group schemes and current algebras: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap.

At the Tau Ceti revision pinned by this repository, two carriers that the roadmap consumes are
not yet available: the Hochschild complex of a comodule with its cohomology
(`TauCeti.Comodule.Cohomology.cohomology`, `Algebra/Coalgebra/Comodule/Cohomology/Basic.lean`)
and the all-degree Chevalley–Eilenberg complex with its relative subcomplex
(`TauCeti.LieModule.Cohomology.cohomology` and `TauCeti.LieModule.Cohomology.relativeCohomology`,
`Algebra/Lie/Cohomology/ChevalleyEilenberg.lean` and `Algebra/Lie/Cohomology/Relative/Basic.lean`).
Both exist in Tau Ceti `main`. The three `sorry`-valued definitions in the first section stand
in for them so that the headline signatures can be written; an implementation uses the Tau Ceti
declarations, never these stand-ins. The coordinate Hopf algebra of the positive loop group
(`TauCeti.HopfAlgebra.positiveLoopHopfAlgebra`, `Algebra/AlgebraicGroup/LoopGroup/Jet.lean`) is
likewise in Tau Ceti `main` only, as is the jet Hopf algebra `TauCeti.HopfAlgebra.jetHopfAlgebra`,
so the jet-group and arc-group headlines of Layer 5 (`Hⁿ(J_N G, M) ≅ Hⁿ(𝔤[t]/(t^N), 𝔤; M)` and
`H^*(SL₂(k⟦u⟧), k) = k = H^*(PGL₂(k⟦u⟧), k)`) are stated in the README and not here; the
truncated current algebras they use are defined below.

Stated below: the unipotent comparison (Layer 3), the Garland–Lepowsky vanishing for
`𝔤[t]` relative to `𝔤` and its consequence for absolute cohomology (Layer 4), the explicit
rank-one computation `Hⁿ(t·𝔰𝔩₂[t], k) ≅ L(2n)^*` in dimension form (Layer 4).
-/

noncomputable section

open CategoryTheory CategoryTheory.Limits
open scoped TensorProduct Polynomial

namespace TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras

universe u v w

/-! ## Stand-ins for carriers that exist in Tau Ceti `main` -/

/-- Rational cohomology `Hⁿ(G, M)` of the affine group scheme `G = Spec H` with coefficients in
the right `H`-comodule `M`. Stand-in for `TauCeti.Comodule.Cohomology.cohomology k H M n`
(ReductiveGroups Layer 1.1 identifies it with the right derived functors of invariants). -/
def rationalCohomology (k : Type u) [Field k] (H : Type v) [CommRing H] [HopfAlgebra k H]
    (M : Type w) [AddCommGroup M] [Module k M] [TauCeti.Comodule k H M] (n : ℕ) :
    ModuleCat.{max v w} k :=
  sorry

/-- Chevalley–Eilenberg cohomology `Hⁿ(L, M)`, with cochains all alternating maps
`L [⋀^Fin n]→ₗ[k] M`. Stand-in for `TauCeti.LieModule.Cohomology.cohomology k L M n`. -/
def lieCohomology (k : Type u) [Field k] (L : Type u) [LieRing L] [LieAlgebra k L]
    (M : Type u) [AddCommGroup M] [Module k M] [LieRingModule L M] [LieModule k L M] (n : ℕ) :
    ModuleCat.{u} k :=
  sorry

/-- Relative Lie algebra cohomology `Hⁿ(L, S; M)`: cochains vanishing when an argument lies in
`S` and invariant under `S`. Stand-in for
`TauCeti.LieModule.Cohomology.relativeCohomology k M S n`. -/
def relativeLieCohomology (k : Type u) [Field k] {L : Type u} [LieRing L] [LieAlgebra k L]
    (M : Type u) [AddCommGroup M] [Module k M] [LieRingModule L M] [LieModule k L M]
    (S : LieSubalgebra k L) (n : ℕ) : ModuleCat.{u} k :=
  sorry

/-! ## Layer 3: unipotent groups in characteristic zero -/

section Unipotent

variable {k : Type u} [Field k]

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The tangent Lie algebra `Lie G`, the counit-valued derivations of `O(G)`. -/
abbrev TangentLie (k : Type u) [Field k] (H : Type u) [CommRing H] [HopfAlgebra k H] :=
  Derivation k H (TauCeti.Bialgebra.CounitAlgebra k H k)

/-- **Hochschild's comparison for unipotent groups.** For a smooth unipotent affine group `U` of
finite type over a field of characteristic zero and a rational `U`-module `M` (of any
dimension), differentiation of cochains is an isomorphism `Hⁿ(U, M) ≅ Hⁿ(Lie U, M)`, where
`Lie U` acts on `M` by `TauCeti.Comodule.differential`. The README fixes the map; this form
records only its target. -/
theorem nonempty_rationalCohomology_iso_lieCohomology_of_unipotent [CharZero k]
    (U : TauCeti.SmoothUnipotentCommHopfAlgCat.{u, u} k)
    (M : Type u) [AddCommGroup M] [Module k M] [TauCeti.Comodule k U.obj M] (n : ℕ) :
    letI : LieRingModule (TangentLie k U.obj) M :=
      LieRingModule.compLieHom M (TauCeti.Comodule.differential (R := k) (H := U.obj) (M := M))
    letI : LieModule k (TangentLie k U.obj) M :=
      LieModule.compLieHom M (TauCeti.Comodule.differential (R := k) (H := U.obj) (M := M))
    Nonempty (rationalCohomology k U.obj M n ≅ lieCohomology k (TangentLie k U.obj) M n) :=
  sorry

end Unipotent

/-! ## Layer 4: current algebras -/

section Currents

variable (k : Type u) [Field k] (L : Type u) [LieRing L] [LieAlgebra k L]

/-- The polynomial current algebra `L[t] = k[t] ⊗ L`. -/
abbrev currentAlgebra : Type u := k[X] ⊗[k] L

/-- The truncated current algebra `L[t]/(t^N) = k[t]/(t^N) ⊗ L`, the Lie algebra of the jet
group `J_N G` when `L = Lie G`. -/
abbrev truncatedCurrentAlgebra (N : ℕ) : Type u :=
  (k[X] ⧸ Ideal.span {(Polynomial.X : k[X]) ^ N}) ⊗[k] L

/-- The constant currents `1 ⊗ L ⊆ L[t]`. -/
def constantCurrents : LieSubalgebra k (currentAlgebra k L) :=
  (LieAlgebra.ExtendScalars.map (Algebra.ofId k k[X]) (LieHom.id : L →ₗ⁅k⁆ L)).range

/-- The constant currents `1 ⊗ L` in the truncated current algebra. -/
def truncatedConstantCurrents (N : ℕ) : LieSubalgebra k (truncatedCurrentAlgebra k L N) :=
  (LieAlgebra.ExtendScalars.map (Algebra.ofId k _) (LieHom.id : L →ₗ⁅k⁆ L)).range

/-- The positive currents `t·L[t]`, the kernel of evaluation at `t = 0`. -/
def positiveCurrents : LieIdeal k (currentAlgebra k L) :=
  (LieAlgebra.ExtendScalars.map (Polynomial.aeval (0 : k)) (LieHom.id : L →ₗ⁅k⁆ L)).ker

/-- **Garland–Lepowsky, relative form.** For a finite-dimensional semisimple Lie algebra over a
field of characteristic zero, `Hⁿ(L[t], L; k) = 0` for `n > 0`. -/
theorem isZero_relativeLieCohomology_currentAlgebra [CharZero k] [FiniteDimensional k L]
    [LieAlgebra.IsSemisimple k L] {n : ℕ} (hn : 0 < n) :
    IsZero (relativeLieCohomology k (TrivialLieModule k (currentAlgebra k L) k)
      (constantCurrents k L) n) :=
  sorry

/-- **Garland–Lepowsky, absolute form.** Restriction along the constant currents is an
isomorphism `Hⁿ(L[t], k) ≅ Hⁿ(L, k)`. The README fixes the map as restriction; this form records
only the target. -/
theorem nonempty_lieCohomology_currentAlgebra_iso [CharZero k] [FiniteDimensional k L]
    [LieAlgebra.IsSemisimple k L] (n : ℕ) :
    Nonempty (lieCohomology k (currentAlgebra k L) (TrivialLieModule k (currentAlgebra k L) k) n ≅
      lieCohomology k L (TrivialLieModule k L k) n) :=
  sorry

/-- **The rank-one computation.** `Hⁿ(t·𝔰𝔩₂[t], k)` is the dual of the irreducible
`𝔰𝔩₂`-module `L(2n)` of highest weight `2n`, concentrated in `t`-degree `n(n+1)/2`; in particular
it has dimension `2n + 1`. The cochains are all alternating maps, so this also says that no other
`t`-degree contributes. -/
theorem finrank_lieCohomology_positiveCurrents_sl₂ [CharZero k] (n : ℕ) :
    Module.finrank k (lieCohomology k (positiveCurrents k (LieAlgebra.SpecialLinear.sl (Fin 2) k))
      (TrivialLieModule k (positiveCurrents k (LieAlgebra.SpecialLinear.sl (Fin 2) k)) k) n) =
        2 * n + 1 :=
  sorry

end Currents

end TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras
