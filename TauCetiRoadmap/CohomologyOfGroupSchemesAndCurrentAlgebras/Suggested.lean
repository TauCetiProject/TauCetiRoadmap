import Mathlib
import TauCeti.Algebra.AlgebraicGroup.LoopGroup.Jet
import TauCeti.Algebra.AlgebraicGroup.Representation.Differential
import TauCeti.Algebra.AlgebraicGroup.Semisimple.Basic
import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.Basic
import TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Basic
import TauCeti.Algebra.AlgebraicGroup.Unipotent.Basic
import TauCeti.Algebra.Coalgebra.Comodule.Abelian
import TauCeti.Algebra.Coalgebra.Comodule.Trivial
import TauCeti.Algebra.HopfAlgebra.WeilRestriction
import TauCeti.Algebra.Lie.GeneralLinear.Finrank
import TauCeti.Algebra.Lie.GeneralLinear.Radical
import TauCeti.Algebra.Lie.Cohomology.Relative.Basic

/-!
# Cohomology of group schemes and current algebras: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here give Lean forms, against the pinned Mathlib and Tau Ceti, for headline
targets; discharging them finishes neither a layer nor the roadmap.

*Models.* For an affine group scheme over a commutative ring `R` with flat coordinate Hopf algebra
`O(G)`, rational cohomology `Hⁿ(G, M)` is `Extⁿ(R, M)` in Tau Ceti's abelian category
`TauCeti.ComoduleCat R O(G)`, from the trivial comodule `R`, in any universe `w` for which
Mathlib's `HasExt.{w}` holds (`HasExt.standard` gives one). This category has enough injectives
(ReductiveGroups Layer 1.1), so these are the right derived functors of invariants, which the
README's Convention 2 identifies with the Hochschild complex. Lie algebra cohomology `Hⁿ(L, M)` is
`Extⁿ_{U(L)}(k, M)` over the universal enveloping algebra, `k` a `U(L)`-module through the
augmentation; the Chevalley–Eilenberg resolution `U(L) ⊗ Λ^• L` of `k` identifies it with the
complex of the README's Convention 3. A rational `G`-module is a module over `Lie G` (the
counit-derivation Lie algebra) through `TauCeti.Comodule.differential`. The jet group `J_N G` is the Weil restriction
`Res_{(k[t]/t^N)/k}` of the base change of `G`, Tau Ceti's `TauCeti.Algebra.WeilRestriction`
(README 5.1).

*Stated below.* Hochschild's theorem for smooth unipotent groups (3.3); for the jet groups
`J_N SL₂` (5.2), the comparison `Hⁿ(J_N SL₂, k) ≅ Hⁿ(𝔰𝔩₂[t]/t^N, 𝔰𝔩₂; k)` of `k`-vector spaces
with trivial coefficients, and the nonvanishing of their higher cohomology for `N ≥ 2`; for a
finite-dimensional Lie algebra `L` with trivial radical (that is, semisimple) in characteristic
zero, the isomorphism `Hⁿ(L[t], k) ≅ Hⁿ(L, k)` (4.5; the README fixes the map as restriction to
the constant currents),
with its instance `Hⁿ(𝔰𝔩₂[t], k) ≅ Hⁿ(𝔰𝔩₂, k)` derived from it, and the relative vanishing
`Hⁿ(L[t], L; k) = 0` for `n > 0` with all cochains (4.5), on Tau Ceti's relative Chevalley–Eilenberg
complex; `dim Hⁿ(t·𝔰𝔩₂[t], k) = 2n + 1` (4.5); and the arc-group theorem `Hⁿ(L⁺G, k) = 0` for
`n > 0` and `G` connected semisimple (5.4).

*Not stated here.*

* Rational hypercohomology of bounded-below complexes (1.5): its spectral sequence
  `Hᵃ(G, H^b(D)) ⇒ H^{a+b}(G, D)` with its grading, and its computation by the Hochschild double
  complex. Mathlib has spectral sequences (`CategoryTheory.SpectralSequence`) but not their
  convergence, which SpectralSequencesAndConvergence supplies. What remains statable, the collapse
  of the spectral sequence for a complex with cohomology in one degree, holds for every complex in
  every abelian category with a derived category and so tests nothing of 1.5.
* The colimit theorem (1.3), the Hochschild–Serre spectral sequence (2.5) and the semidirect
  product isomorphism `Hⁿ(K ⋊ Q, M) ≅ Hⁿ(K, M)^Q` (2.6): they compare cohomology groups along the
  pullback maps of 1.2 and use the action of a quotient on `Hⁿ(N, M)`, both of which are targets
  of this roadmap (1.2, 2.4, 2.6). At the pins the pullback is only `Functor.mapExtAddHom` of
  `TauCeti.ComoduleCat.corestrict`, under which the trivial comodule is preserved only up to
  isomorphism. Mathlib has no spectral sequence of a composite functor.
* Hochschild's theorem for connected groups (3.4) and the jet-group comparison (5.2) for a general
  `G`: they compute `Hⁿ(G, M)` as `Hⁿ(𝔤, 𝔩; M)` with `𝔩` the Lie algebra of a Levi complement `L`
  of `G`, and neither pinned library has Levi complements of smooth connected affine groups
  (ReductiveGroups 6A). Tau Ceti has the unipotent radical and the Levi decomposition of the
  dynamic parabolic of a cocharacter, not the decomposition `G = R_u(G) ⋊ L` of an arbitrary smooth
  connected group. The case `G = SL₂` of 5.2 with trivial coefficients, where `L = G` and
  `𝔩 = 𝔤`, is stated below.
* The Garland–Lepowsky theorem for the parabolics of symmetrizable Kac–Moody algebras whose Levi
  factor is of finite type, and its finite-type case, Kostant's theorem with coefficients (4.4):
  Tau Ceti has the presented algebra `TauCeti.KacMoody.PresentedLieAlgebra` of a realization and
  its simple highest-weight modules `TauCeti.KacMoody.IrreducibleModule`, but neither pinned
  library has the Levi subalgebras and nilradicals of a parabolic other than the Borel, or Lie
  algebra homology, which KacMoody and 4.4 supply.
* Garland's decomposition of `Hⁿ(t𝔤[t], k)` as a graded `𝔤`-module and the Laplacian identity
  for `𝔰𝔩₂` (4.5): neither `Ext` over `U(t𝔤[t])` nor the pinned Chevalley–Eilenberg cohomology of
  `t𝔤[t]` carries the action of the constant `𝔤` or the weight grading.
* The low-weight results with coefficients (5.5): their coefficients are `G`-modules pulled back
  along evaluation at `0`, which at the pins is only a homomorphism of point groups
  (`TauCeti.HopfAlgebra.positiveLoopEvalZero`), not a Hopf algebra map `O(G) → O(L⁺G)`, and their
  weights are those of loop rotation, which at the pins is likewise an action on points only: the
  homothety `t ↦ ut` (`TauCeti.FormalCoordinate.homothety`) acts on `G(R⟦t⟧)` by substituting
  `u⁻¹t` (`TauCeti.FormalCoordinate.instMulDistribMulActionWithConv`), naturally in `R`, with no
  coaction of `O(𝔾_m)` on `O(L⁺G)`, so no weight grading of `O(L⁺G)` or of its cohomology.
-/

noncomputable section

open CategoryTheory
open scoped TensorProduct Polynomial

namespace TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras

universe u w

attribute [local instance] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-! ## Rational cohomology and Lie algebra cohomology -/

section Models

variable (R : Type u) [CommRing R] (A : Type u) [CommRing A] [HopfAlgebra R A] [Module.Flat R A]

/-- Rational cohomology `Hⁿ(G, M)` of the affine group scheme with flat coordinate Hopf algebra
`A`, as `Extⁿ(R, M)` in the abelian category of `A`-comodules from the trivial comodule
`TauCeti.ComoduleCat.trivial R A`, for any universe `w` in which these `Ext` groups exist. -/
def rationalCohomology [HasExt.{w} (TauCeti.ComoduleCat.{u, u, u} R A)]
    (M : TauCeti.ComoduleCat.{u, u, u} R A) (n : ℕ) : Type w :=
  Abelian.Ext (TauCeti.ComoduleCat.trivial R A) M n

instance [HasExt.{w} (TauCeti.ComoduleCat.{u, u, u} R A)] (M : TauCeti.ComoduleCat.{u, u, u} R A)
    (n : ℕ) : AddCommGroup (rationalCohomology.{u, w} R A M n) :=
  inferInstanceAs (AddCommGroup (Abelian.Ext (TauCeti.ComoduleCat.trivial R A) M n))

/-- The `R`-module structure of `Hⁿ(G, M)`: Mathlib's module structure on `Ext` in an `R`-linear
abelian category, the category of comodules being `R`-linear (`TauCeti.ComoduleCat.linear`). -/
instance [HasExt.{w} (TauCeti.ComoduleCat.{u, u, u} R A)] (M : TauCeti.ComoduleCat.{u, u, u} R A)
    (n : ℕ) : Module R (rationalCohomology.{u, w} R A M n) :=
  inferInstanceAs (Module R (Abelian.Ext (TauCeti.ComoduleCat.trivial R A) M n))

/-- The Lie algebra `Lie G` of the group with coordinate Hopf algebra `A`: the counit-valued
derivations, with Tau Ceti's bracket. -/
abbrev tangentLieAlgebra : Type u :=
  Derivation R A (TauCeti.Bialgebra.CounitAlgebra R A R)

/-- A rational `G`-module as a module over the enveloping algebra of `Lie G`, through the
differentiated representation `TauCeti.Comodule.differential`. -/
def differentiatedModule (M : TauCeti.ComoduleCat.{u, u, u} R A) :
    ModuleCat.{u} (UniversalEnvelopingAlgebra R (tangentLieAlgebra R A)) :=
  letI : Module (UniversalEnvelopingAlgebra R (tangentLieAlgebra R A)) M :=
    Module.compHom M (UniversalEnvelopingAlgebra.lift R
      (TauCeti.Comodule.differential (R := R) (H := A) (M := M))).toRingHom
  ModuleCat.of _ M

end Models

variable (k : Type u) [Field k]

section Lie

variable (L : Type u) [LieRing L] [LieAlgebra k L]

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

end Lie

/-! ## Layer 3: Hochschild's theorem for unipotent groups -/

/-- **Hochschild's theorem for unipotent groups (3.3).** Over a field of characteristic zero,
for a smooth unipotent group `U` of finite type and every rational `U`-module `M`,
`Hⁿ(U, M) ≅ Hⁿ(Lie U, M)`. The README fixes the map as the comparison `Φ` of 3.2; this form
records only its target. -/
theorem nonempty_rationalCohomology_addEquiv_of_smoothUnipotent [CharZero k]
    (U : TauCeti.FiniteTypeCommHopfAlgCat.{u, u} k)
    (hU : TauCeti.smoothUnipotentCommHopfAlgProperty k U)
    [HasExt.{w} (TauCeti.ComoduleCat.{u, u, u} k U)]
    (M : TauCeti.ComoduleCat.{u, u, u} k U) (n : ℕ) :
    Nonempty (rationalCohomology.{u, w} k U M n ≃+
      Abelian.Ext.{u} (trivialEnvelopingModule k (tangentLieAlgebra k U))
        (differentiatedModule k U M) n) :=
  sorry

/-! ## Layer 4: current algebras -/

section Currents

variable (L : Type u) [LieRing L] [LieAlgebra k L]

/-- The polynomial current algebra `L[t] = k[t] ⊗ L`. -/
abbrev currentAlgebra : Type u := k[X] ⊗[k] L

/-- The positive currents `t·L[t]`, the kernel of evaluation at `t = 0`. -/
def positiveCurrents : LieIdeal k (currentAlgebra k L) :=
  (LieAlgebra.ExtendScalars.map (Polynomial.aeval (0 : k)) (LieHom.id : L →ₗ⁅k⁆ L)).ker

/-- **Garland's theorem, absolute form (4.5).** For a finite-dimensional Lie algebra `L` with
trivial radical over a field of characteristic zero (equivalently, `L` semisimple),
`Hⁿ(L[t], k) ≅ Hⁿ(L, k)` for every `n`, cohomology being taken with all cochains. The README
derives it from the Garland–Lepowsky theorem (4.4) and fixes the map as restriction to the
constant currents; this form records only its target. -/
theorem nonempty_lieCohomology_currentAlgebra_iso [CharZero k] [FiniteDimensional k L]
    [LieAlgebra.HasTrivialRadical k L] (n : ℕ) :
    Nonempty (lieCohomology k (currentAlgebra k L) n ≅ lieCohomology k L n) :=
  sorry

/-- The constant currents `1 ⊗ L ⊆ L[t]`: the image of `k ⊗ L` under scalar extension along
`k → k[t]`. -/
def constantCurrents : LieSubalgebra k (currentAlgebra k L) :=
  (LieAlgebra.ExtendScalars.map (Algebra.ofId k k[X]) (LieHom.id : L →ₗ⁅k⁆ L)).range

/-- **Garland's theorem, relative form (4.5).** For a finite-dimensional Lie algebra `L` with
trivial radical over a field of characteristic zero (equivalently, `L` semisimple), the relative
cohomology `Hⁿ(L[t], L; k)` of the current algebra relative to its constant currents, with
trivial coefficients and all relative cochains, vanishes for `n > 0`; in degree zero it is `k`.
The relative complex is the product over weights of the `L`-invariants of the finite-dimensional
weight pieces of the cochain complex of `t·L[t]`; by complete reducibility their cohomology is the
`L`-invariant part of the weight pieces of `Hⁿ(t·L[t], k)`, which Garland's theorem makes zero for
`n > 0`. -/
theorem subsingleton_relativeCohomology_currentAlgebra [CharZero k] [FiniteDimensional k L]
    [LieAlgebra.HasTrivialRadical k L] (n : ℕ) (hn : 0 < n) :
    Subsingleton (TauCeti.LieModule.Cohomology.relativeCohomology k
      (TrivialLieModule k (currentAlgebra k L) k) (constantCurrents k L) n) :=
  sorry

/-- **The `𝔰𝔩₂` case (4.5).** Over a field of characteristic zero,
`Hⁿ(𝔰𝔩₂[t], k) ≅ Hⁿ(𝔰𝔩₂, k)` for every `n`: the instance `L = 𝔰𝔩₂` of
`nonempty_lieCohomology_currentAlgebra_iso`, through Tau Ceti's trivial-radical instance for
`sl n`. -/
theorem nonempty_lieCohomology_currentAlgebra_sl₂_iso [CharZero k] (n : ℕ) :
    Nonempty (lieCohomology k (currentAlgebra k (LieAlgebra.SpecialLinear.sl (Fin 2) k)) n ≅
      lieCohomology k (LieAlgebra.SpecialLinear.sl (Fin 2) k) n) :=
  nonempty_lieCohomology_currentAlgebra_iso k _ n

/-- **The rank-one computation (4.5).** Over a field of characteristic zero, `Hⁿ(t·𝔰𝔩₂[t], k)`
is the irreducible `𝔰𝔩₂`-module `L(2n)` of highest weight `2n`, concentrated in `t`-degree
`n(n+1)/2`; in particular it has dimension `2n + 1`. Cohomology is taken with all cochains, so
this also says that no other `t`-degree contributes. -/
theorem finrank_lieCohomology_positiveCurrents_sl₂ [CharZero k] (n : ℕ) :
    Module.finrank k
      (lieCohomology k (positiveCurrents k (LieAlgebra.SpecialLinear.sl (Fin 2) k)) n) =
        2 * n + 1 :=
  sorry

end Currents

/-! ## Layer 5: jet groups and arc groups -/

section Jets

/-- The truncated polynomial ring `k[t]/(t^N)`. -/
abbrev jetAlgebra (N : ℕ) : Type u := AdjoinRoot ((Polynomial.X : k[X]) ^ N)

instance (N : ℕ) : Module.Finite k (jetAlgebra k N) :=
  (AdjoinRoot.powerBasis' (Polynomial.monic_X_pow N)).finite

/-- The coordinate Hopf algebra `O(SL₂)`, as a finite-type Hopf algebra. -/
abbrev slTwoCoordinate : TauCeti.FiniteTypeCommHopfAlgCat.{u, u} k :=
  TauCeti.SpecialLinear.finiteTypeCoordinateHopfAlgebra k 2

instance : Algebra.FinitePresentation k (slTwoCoordinate k) :=
  Algebra.FinitePresentation.of_finiteType.mp (slTwoCoordinate k).property

/-- The coordinate Hopf algebra of the jet group `J_N SL₂`, with points `SL₂(R[t]/t^N)`: the
Weil restriction along `k → k[t]/(t^N)` of the base change of `SL₂`. -/
abbrev jetSL₂ (N : ℕ) : Type u :=
  TauCeti.Algebra.WeilRestriction k (jetAlgebra k N) (jetAlgebra k N ⊗[k] slTwoCoordinate k)

/-- **Jet-group cohomology as relative Lie algebra cohomology (5.2), reductive case.** Over a
field of characteristic zero, the rational cohomology of the jet group `J_N SL₂` with trivial
coefficients is, as a `k`-vector space, the cohomology of `𝔰𝔩₂[t]/t^N` relative to the constant
jets `𝔰𝔩₂`, with trivial coefficients: `Hⁿ(J_N SL₂, k) ≅ Hⁿ(𝔰𝔩₂[t]/t^N, 𝔰𝔩₂; k)`. This is 5.2's
comparison for `G = SL₂`, where the Levi complement is `G` itself, so `𝔩 = 𝔤`. -/
theorem nonempty_rationalCohomology_jetSL₂_linearEquiv_relativeCohomology [CharZero k] (N : ℕ)
    [HasExt.{w} (TauCeti.ComoduleCat.{u, u, u} k (jetSL₂ k N))] (n : ℕ) :
    Nonempty
      (rationalCohomology.{u, w} k (jetSL₂ k N) (TauCeti.ComoduleCat.trivial k _) n ≃ₗ[k]
        TauCeti.LieModule.Cohomology.relativeCohomology k
          (TrivialLieModule k (jetAlgebra k N ⊗[k] LieAlgebra.SpecialLinear.sl (Fin 2) k) k)
          (LieAlgebra.ExtendScalars.map (Algebra.ofId k (jetAlgebra k N))
            (LieHom.id : LieAlgebra.SpecialLinear.sl (Fin 2) k →ₗ⁅k⁆ _)).range n) :=
  sorry

/-- **Jet groups have higher cohomology (5.2).** Over a field of characteristic zero, for every
`N ≥ 2` the jet group `J_N SL₂` has nonzero rational cohomology with trivial coefficients in some
positive degree (in degree `3(N − 1)`, the top degree of `t𝔰𝔩₂[t]/t^N`), although
`H^*(L⁺SL₂, k) = k` (5.4). -/
theorem exists_nontrivial_rationalCohomology_jetSL₂ [CharZero k] (N : ℕ) (hN : 2 ≤ N)
    [HasExt.{w} (TauCeti.ComoduleCat.{u, u, u} k (jetSL₂ k N))] :
    ∃ n, 0 < n ∧
      Nontrivial
        (rationalCohomology.{u, w} k (jetSL₂ k N) (TauCeti.ComoduleCat.trivial k _) n) :=
  sorry

/-- The coordinate Hopf algebra `O(L⁺G)` is flat over the field `k`, being free, as
`rationalCohomology` requires. -/
instance (G : TauCeti.FiniteTypeCommHopfAlgCat.{u, u} k) :
    Module.Flat k (TauCeti.HopfAlgebra.positiveLoopHopfAlgebra k G) :=
  haveI := Module.Free.of_divisionRing k (TauCeti.HopfAlgebra.positiveLoopHopfAlgebra k G)
  Module.Flat.of_free

/-- **The arc-group theorem (5.4).** Over a field of characteristic zero, let `G` be a connected
semisimple group (Tau Ceti's `semisimpleCommHopfAlgProperty`: smooth, geometrically connected, and
with no nontrivial smooth connected normal solvable subgroup over an algebraic closure). Its
positive loop group `L⁺G`, with points `G(R⟦t⟧)` and coordinate Hopf algebra Tau Ceti's
`positiveLoopHopfAlgebra k O(G)`, has `Hⁿ(L⁺G, k) = 0` for `n > 0`, that is `H^*(L⁺G, k) = k`.
This is rational cohomology of the group scheme `L⁺G`, not of the abstract group `G(k⟦t⟧)`. -/
theorem subsingleton_rationalCohomology_positiveLoop [CharZero k]
    (G : TauCeti.FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : TauCeti.semisimpleCommHopfAlgProperty k G)
    [HasExt.{w} (TauCeti.ComoduleCat.{u, u, u} k
      (TauCeti.HopfAlgebra.positiveLoopHopfAlgebra k G))]
    (n : ℕ) (hn : 0 < n) :
    Subsingleton
      (rationalCohomology.{u, w} k (TauCeti.HopfAlgebra.positiveLoopHopfAlgebra k G)
        (TauCeti.ComoduleCat.trivial k _) n) :=
  sorry

end Jets

end TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras
