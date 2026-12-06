import Mathlib
import TauCeti.Algebra.AlgebraicGroup.Representation.Differential
import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.Basic
import TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Basic
import TauCeti.Algebra.AlgebraicGroup.Unipotent.Basic
import TauCeti.Algebra.Coalgebra.Comodule.Abelian
import TauCeti.Algebra.Coalgebra.Comodule.Trivial
import TauCeti.Algebra.HopfAlgebra.WeilRestriction
import TauCeti.Algebra.Lie.GeneralLinear.Finrank
import TauCeti.Algebra.Lie.GeneralLinear.Radical

/-!
# Cohomology of group schemes and current algebras: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here give Lean forms, against the pinned Mathlib and Tau Ceti, for headline
targets; discharging them finishes neither a layer nor the roadmap.

*Models.* For an affine group scheme over a commutative ring `R` with flat coordinate Hopf algebra
`O(G)`, rational cohomology `Hⁿ(G, M)` is `Extⁿ(R, M)` in Tau Ceti's abelian category
`TauCeti.ComoduleCat R O(G)`, from the trivial comodule `R`, with Mathlib's `HasExt.standard`, and
rational hypercohomology `Hⁿ(G, D)` of a complex `D` is `Hom(R, D[n])` in the derived category,
with `HasDerivedCategory.standard`. This category has enough injectives (ReductiveGroups Layer
1.1), so these are the right derived functors of invariants, which the README's Convention 2 and
1.5 identify with the Hochschild complex. Lie algebra cohomology `Hⁿ(L, M)` is `Extⁿ_{U(L)}(k, M)` over the universal
enveloping algebra, `k` a `U(L)`-module through the augmentation; the Chevalley–Eilenberg
resolution `U(L) ⊗ Λ^• L` of `k` identifies it with the complex of the README's Convention 3. A
rational `G`-module is a module over `Lie G` (the counit-derivation Lie algebra) through
`TauCeti.Comodule.differential`. The jet group `J_N G` is the Weil restriction
`Res_{(k[t]/t^N)/k}` of the base change of `G`, Tau Ceti's `TauCeti.Algebra.WeilRestriction`
(README 5.1).

*Stated below.* The degeneration of the hypercohomology spectral sequence for a complex with
cohomology in one degree, over any commutative ring (1.5); Hochschild's theorem for smooth unipotent groups (3.3); the nonvanishing of the
higher cohomology of the jet groups `J_N SL₂` for `N ≥ 2` (5.2); the isomorphism
for a finite-dimensional Lie algebra `L` with trivial radical (that is, semisimple) in
characteristic zero, the isomorphism `Hⁿ(L[t], k) ≅ Hⁿ(L, k)` (4.5; the README fixes the map as
restriction to the constant currents), with its instance `Hⁿ(𝔰𝔩₂[t], k) ≅ Hⁿ(𝔰𝔩₂, k)` derived from
it; and `dim Hⁿ(t·𝔰𝔩₂[t], k) = 2n + 1` (4.5).

*Not stated here.*

* The hypercohomology spectral sequence itself (1.5), with its grading: Mathlib has spectral
  sequences (`CategoryTheory.SpectralSequence`) but not their convergence, which
  SpectralSequencesAndConvergence supplies.
* The colimit theorem (1.3), the Hochschild–Serre spectral sequence (2.5) and the semidirect
  product isomorphism `Hⁿ(K ⋊ Q, M) ≅ Hⁿ(K, M)^Q` (2.6): they compare cohomology groups along the
  pullback maps of 1.2 and use the action of a quotient on `Hⁿ(N, M)`, both of which are targets
  of this roadmap (1.2, 2.4, 2.6). At the pins the pullback is only `Functor.mapExtAddHom` of
  `TauCeti.ComoduleCat.corestrict`, under which the trivial comodule is preserved only up to
  isomorphism. Mathlib has no spectral sequence of a composite functor.
* The relative vanishing `Hⁿ(𝔤[t], 𝔤; k) = 0` for `n > 0` (4.5), Hochschild's theorem for
  connected groups (3.4) and the jet-group comparison (5.2): they are statements about relative
  Chevalley–Eilenberg cohomology, which neither pinned library has.
* The Garland–Lepowsky theorem for parabolics of symmetrizable Kac–Moody algebras (4.4): neither
  pinned library has Kac–Moody algebras, their integrable highest-weight modules or Lie algebra
  homology, which KacMoody and 4.4 supply.
* Garland's decomposition of `Hⁿ(t𝔤[t], k)` as a graded `𝔤`-module and the Laplacian identity
  for `𝔰𝔩₂` (4.5): `Ext` over `U(t𝔤[t])` carries neither the action of `𝔤` nor the weight
  grading, and the pinned Chevalley–Eilenberg complex exists only in degrees at most two.
* The arc-group theorem `H^*(L⁺G, k) = k` (5.4) and the low-weight results with coefficients
  (5.5): the coordinate Hopf algebra of the positive loop group `L⁺G` is absent at the pins.
-/

noncomputable section

open CategoryTheory
open scoped TensorProduct Polynomial

namespace TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras

universe u

attribute [local instance] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-! ## Rational cohomology, hypercohomology and Lie algebra cohomology -/

section Models

attribute [local instance] HasDerivedCategory.standard

variable (R : Type u) [CommRing R] (A : Type u) [CommRing A] [HopfAlgebra R A] [Module.Flat R A]

/-- The trivial comodule `R` over the coordinate Hopf algebra `A = O(G)`, with coaction
`c ↦ c ⊗ 1`. -/
def trivialComodule : TauCeti.ComoduleCat.{u, u, u} R A :=
  letI : TauCeti.Comodule R A R := TauCeti.Comodule.trivial
  TauCeti.ComoduleCat.of R A R

/-- Rational cohomology `Hⁿ(G, M)` of the affine group scheme with flat coordinate Hopf algebra
`A`, as `Extⁿ(R, M)` in the abelian category of `A`-comodules. -/
def rationalCohomology (M : TauCeti.ComoduleCat.{u, u, u} R A) (n : ℕ) : Type (u + 1) :=
  letI := HasExt.standard (TauCeti.ComoduleCat.{u, u, u} R A)
  Abelian.Ext (trivialComodule R A) M n

instance (M : TauCeti.ComoduleCat.{u, u, u} R A) (n : ℕ) :
    AddCommGroup (rationalCohomology R A M n) :=
  letI := HasExt.standard (TauCeti.ComoduleCat.{u, u, u} R A)
  inferInstanceAs (AddCommGroup (Abelian.Ext (trivialComodule R A) M n))

/-- Rational hypercohomology `Hⁿ(G, D)` of a cochain complex `D` of `A`-comodules (README 1.5),
as `Hom(R, D[n])` in the derived category of `A`-comodules. For bounded-below `D` this is the
hyper-derived functor of invariants. -/
def rationalHypercohomology (D : CochainComplex (TauCeti.ComoduleCat.{u, u, u} R A) ℤ) (n : ℤ) :
    Type (u + 1) :=
  ShiftedHom ((DerivedCategory.singleFunctor _ 0).obj (trivialComodule R A))
    (DerivedCategory.Q.obj D) n

instance (D : CochainComplex (TauCeti.ComoduleCat.{u, u, u} R A) ℤ) (n : ℤ) :
    AddCommGroup (rationalHypercohomology R A D n) :=
  inferInstanceAs (AddCommGroup (ShiftedHom ((DerivedCategory.singleFunctor _ 0).obj
    (trivialComodule R A)) (DerivedCategory.Q.obj D) n))

/-- **Degeneration of the hypercohomology spectral sequence (1.5).** If a bounded-below complex
`D` of comodules has cohomology only in degree `b₀`, then
`H^{b₀ + m}(G, D) ≅ H^m(G, H^{b₀}(D))`: the spectral sequence
`E₂^{a,b} = Hᵃ(G, H^b(D)) ⇒ H^{a+b}(G, D)` is concentrated in one row. The spectral sequence
itself, with its convergence and its compatibility with gradings, is the README's target; the
convergence of spectral sequences is SpectralSequencesAndConvergence vocabulary that the pinned
libraries lack. -/
theorem nonempty_rationalHypercohomology_addEquiv_of_isZero_homology
    (D : CochainComplex (TauCeti.ComoduleCat.{u, u, u} R A) ℤ) (a : ℤ) [D.IsStrictlyGE a]
    (b₀ : ℤ) (hD : ∀ b ≠ b₀, Limits.IsZero (D.homology b)) (m : ℕ) :
    Nonempty (rationalHypercohomology R A D (b₀ + m) ≃+
      rationalCohomology R A (D.homology b₀) m) :=
  sorry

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
    (M : TauCeti.ComoduleCat.{u, u, u} k U) (n : ℕ) :
    Nonempty (rationalCohomology k U M n ≃+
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

/-! ## Layer 5: jet groups -/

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

/-- **Jet groups have higher cohomology (5.2).** Over a field of characteristic zero, for every
`N ≥ 2` the jet group `J_N SL₂` has nonzero rational cohomology with trivial coefficients in some
positive degree (in degree `3(N − 1)`, the top degree of `t𝔰𝔩₂[t]/t^N`), although
`H^*(L⁺SL₂, k) = k` (5.4). -/
theorem exists_nontrivial_rationalCohomology_jetSL₂ [CharZero k] (N : ℕ) (hN : 2 ≤ N) :
    ∃ n, 0 < n ∧ Nontrivial (rationalCohomology k (jetSL₂ k N) (trivialComodule k _) n) :=
  sorry

end Jets

end TauCetiRoadmap.CohomologyOfGroupSchemesAndCurrentAlgebras
