import Mathlib

/-!
# Cohomology of group schemes and current algebras: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the
pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are statable there, each
with `sorry`.

Lie algebra cohomology with trivial coefficients is written as `Extⁿ_{U(L)}(k, k)` in the
category of modules over the universal enveloping algebra `U(L)`, where `k` is a `U(L)`-module
through the augmentation. The Chevalley–Eilenberg resolution `U(L) ⊗ Λ^• L` of `k` identifies
this with the cohomology of the complex of all alternating cochains `L [⋀^Fin n]→ₗ[k] k`, the
model of the README's Convention 3, for every Lie algebra over a field.

Stated below (Layer 4): the consequence `Hⁿ(𝔰𝔩₂[t], k) ≅ Hⁿ(𝔰𝔩₂, k)` of the Laplacian identity
(4.4); for a finite-dimensional semisimple Lie algebra `L` over a field of characteristic zero,
`Hⁿ(L[t], k)` and `Hⁿ(L, k)` are isomorphic (4.5; the README fixes the map as restriction to the
constant currents); and `Hⁿ(t·𝔰𝔩₂[t], k)` has dimension `2n + 1` (4.5).

Not statable at the pins:

* the colimit theorem (1.3), the Hochschild–Serre spectral sequence (2.5) and its split form
  (2.6), Hochschild's
  comparisons for unipotent and for connected groups (3.3, 3.4), the jet-group comparison (5.2),
  the arc-group theorem `H^*(L⁺G, k) = k` (5.4) and the low-weight results with coefficients
  (5.5): each needs rational cohomology of a comodule. The pinned Tau Ceti has no Hochschild
  complex of a comodule, and no enough-injectives or `HasExt` instance on `TauCeti.ComoduleCat`
  through which `Ext` from the trivial comodule could serve instead. The results of Layer 5 also
  need the jet and positive-loop Hopf algebras, which the pinned Tau Ceti lacks;
* the relative vanishing `Hⁿ(𝔤[t], 𝔤; k) = 0` for `n > 0` (4.4, 4.5), and the relative forms of
  3.4 and 5.2: they need relative Chevalley–Eilenberg cohomology, which neither pinned library has;
* the codifferential `∂` of `t𝔰𝔩₂[t]` and the Laplacian identity `d∂ + ∂d = 2w − ½Ω` (4.4): they
  need the Chevalley–Eilenberg differential in all degrees;
* the Garland–Lepowsky decomposition of `Hⁿ(t𝔤[t], k)` as a graded `𝔤`-module (4.5): it needs the
  action of `𝔤` and the weight grading on `Hⁿ(t𝔤[t], k)`, which come from the Chevalley–Eilenberg
  complex in all degrees; the pinned Tau Ceti has that complex only in degrees at most two, and
  `Ext` over `U(t𝔤[t])` carries neither structure.
-/

noncomputable section

open CategoryTheory
open scoped TensorProduct Polynomial

namespace TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras

universe u

/-! ## Layer 4: current algebras -/

section Currents

variable (k : Type u) [Field k] (L : Type u) [LieRing L] [LieAlgebra k L]

attribute [local instance] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The trivial module `k` over the universal enveloping algebra `U(L)`: `U(L)` acts through the
augmentation `U(L) → k`, the algebra map extending the zero Lie algebra map `L → k`. -/
def trivialEnvelopingModule : ModuleCat.{u} (UniversalEnvelopingAlgebra k L) :=
  letI : Module (UniversalEnvelopingAlgebra k L) k :=
    Module.compHom k (UniversalEnvelopingAlgebra.lift k (0 : L →ₗ⁅k⁆ k)).toRingHom
  ModuleCat.of _ k

/-- Lie algebra cohomology `Hⁿ(L, k)` with trivial coefficients, as the `k`-module
`Extⁿ_{U(L)}(k, k)`. -/
def lieCohomology (n : ℕ) : ModuleCat.{u} k :=
  ModuleCat.of k
    (Abelian.Ext.{u} (trivialEnvelopingModule k L) (trivialEnvelopingModule k L) n)

/-- The polynomial current algebra `L[t] = k[t] ⊗ L`. -/
abbrev currentAlgebra : Type u := k[X] ⊗[k] L

/-- The positive currents `t·L[t]`, the kernel of evaluation at `t = 0`. -/
def positiveCurrents : LieIdeal k (currentAlgebra k L) :=
  (LieAlgebra.ExtendScalars.map (Polynomial.aeval (0 : k)) (LieHom.id : L →ₗ⁅k⁆ L)).ker

/-- **The rank-one absolute form (4.4).** Over a field of characteristic zero,
`Hⁿ(𝔰𝔩₂[t], k) ≅ Hⁿ(𝔰𝔩₂, k)` for every `n`. The README derives this from the vanishing of
`Hⁿ(t·𝔰𝔩₂[t], k)^{𝔰𝔩₂}` for `n > 0`, proved by the Laplacian identity without Kac–Moody theory;
it is the case `L = 𝔰𝔩₂` of `nonempty_lieCohomology_currentAlgebra_iso`, stated separately because
it is a separate target with a separate proof. -/
theorem nonempty_lieCohomology_currentAlgebra_sl₂_iso [CharZero k] (n : ℕ) :
    Nonempty (lieCohomology k (currentAlgebra k (LieAlgebra.SpecialLinear.sl (Fin 2) k)) n ≅
      lieCohomology k (LieAlgebra.SpecialLinear.sl (Fin 2) k) n) :=
  sorry

/-- **Garland–Lepowsky, absolute form (4.5).** For a finite-dimensional semisimple Lie algebra `L` over
a field of characteristic zero, `Hⁿ(L[t], k) ≅ Hⁿ(L, k)` for every `n`, cohomology being taken
with all cochains. The README fixes the map as restriction to the constant currents; this form
records only its target. -/
theorem nonempty_lieCohomology_currentAlgebra_iso [CharZero k] [FiniteDimensional k L]
    [LieAlgebra.IsSemisimple k L] (n : ℕ) :
    Nonempty (lieCohomology k (currentAlgebra k L) n ≅ lieCohomology k L n) :=
  sorry

/-- **The rank-one computation (4.5).** Over a field of characteristic zero, `Hⁿ(t·𝔰𝔩₂[t], k)` is the
irreducible `𝔰𝔩₂`-module `L(2n)` of highest weight `2n`, concentrated in `t`-degree
`n(n+1)/2`; in particular it has dimension `2n + 1`. Cohomology is taken with all cochains, so
this also says that no other `t`-degree contributes. -/
theorem finrank_lieCohomology_positiveCurrents_sl₂ [CharZero k] (n : ℕ) :
    Module.finrank k
      (lieCohomology k (positiveCurrents k (LieAlgebra.SpecialLinear.sl (Fin 2) k)) n) =
        2 * n + 1 :=
  sorry

end Currents

end TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras
