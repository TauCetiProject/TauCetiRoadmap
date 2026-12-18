import Mathlib
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Covolume
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.Distance
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.ProperAction
import TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested

/-!
# Geometrically finite Kleinian groups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`,
and these declarations are suggested forms, not a checklist. They pin the action of `PSL(2, ℂ)`
on the Riemann sphere `Ĉ = OnePoint ℂ`, the limit set (CoarseGeometryOfGroupsDictionary's
`limitSet`, for the restricted action on `Ĉ`), elementary groups, conical and bounded parabolic
limit points, geometric finiteness in the Beardon–Maskit form, convex cocompactness,
quasi-Fuchsian groups and the critical exponent, and state the headline theorems with `sorry`.

Every definition has a real body. The action of `PSL(2, ℂ)` on `Ĉ` descends Mathlib's action of
`GL (Fin 2) ℂ` on `OnePoint ℂ`; the one proof obligation of the descent, that the centre of
`SL(2, ℂ)` acts trivially, is the theorem `center_le_ker_slToPerm`.

Hyperbolic space `ℍ³` is Tau Ceti's `TauCeti.UpperHalfSpace ℂ` with its Möbius action, metric and
volume. Not represented here, because their carriers are not in Tau Ceti or Mathlib: convex
hulls and the convex core (§§3.1–3.2), the Kleinian manifold (§6.1), quasiconformal maps of the
sphere (TeichmullerGeometry §7.4), Teichmüller spaces (Bers' theorem, §10.2), the Gromov boundary
of a hyperbolic group (§5.2 states the boundary-free form) and Patterson–Sullivan measures
(§11.2).
-/

namespace TauCetiRoadmap.GeometricallyFiniteKleinianGroups

open Set Filter Topology MeasureTheory Matrix TauCeti
open scoped MatrixGroups ENNReal NNReal Pointwise

noncomputable section

/-- The Riemann sphere `Ĉ = ℂ ∪ {∞}`. -/
scoped notation "Ĉ" => OnePoint ℂ

/-- Hyperbolic `3`-space, Tau Ceti's upper half-space model over `ℂ`. -/
scoped notation "ℍ³" => TauCeti.UpperHalfSpace ℂ

attribute [local instance] Classical.decEq

/-! ## Layer 1: Möbius geometry -/

/-- 1.1 The Möbius action of `SL(2, ℂ)` on `Ĉ`, as permutations, through Mathlib's action of
`GL (Fin 2) ℂ` on `OnePoint ℂ`: `(a b; c d)` acts by `z ↦ (a z + b)/(c z + d)`. -/
def slToPerm : SL(2, ℂ) →* Equiv.Perm Ĉ :=
  (MulAction.toPermHom (GL (Fin 2) ℂ) Ĉ).comp Matrix.SpecialLinearGroup.toGL

/-- 1.1 The centre `{±1}` of `SL(2, ℂ)` acts trivially on `Ĉ`. -/
theorem center_le_ker_slToPerm : Subgroup.center SL(2, ℂ) ≤ slToPerm.ker := by
  sorry

/-- 1.1 The Möbius action of `PSL(2, ℂ)` on `Ĉ`, as permutations. -/
def pslToPerm : PSL(2, ℂ) →* Equiv.Perm Ĉ :=
  QuotientGroup.lift _ slToPerm center_le_ker_slToPerm

/-- 1.1 The Möbius action of `PSL(2, ℂ)` on the Riemann sphere. -/
instance : MulAction PSL(2, ℂ) Ĉ := MulAction.compHom Ĉ pslToPerm

/-- 1.1 Möbius transformations are homeomorphisms of `Ĉ`. -/
theorem continuousConstSMul : ContinuousConstSMul PSL(2, ℂ) Ĉ := by
  sorry

/-- 1.1 The action on `Ĉ` is jointly continuous for the quotient topology of `PSL(2, ℂ)`. -/
theorem continuousSMul : ContinuousSMul PSL(2, ℂ) Ĉ := by
  sorry

/-- 1.1 `PSL(2, ℂ)` acts simply transitively on ordered triples of distinct points of `Ĉ`. -/
theorem existsUnique_smul_eq_triple (x y : Fin 3 → Ĉ) (hx : Function.Injective x)
    (hy : Function.Injective y) : ∃! g : PSL(2, ℂ), ∀ i, g • x i = y i := by
  sorry

/-- 1.3 The square of the trace is well defined on `PSL(2, ℂ)`. -/
def traceSq (g : PSL(2, ℂ)) : ℂ :=
  Quotient.liftOn' g (fun A : SL(2, ℂ) => (A : Matrix (Fin 2) (Fin 2) ℂ).trace ^ 2) (by
    rintro A B h
    sorry)

/-- 1.3 A nontrivial element is *parabolic* if `tr² = 4`. -/
def IsParabolicElt (g : PSL(2, ℂ)) : Prop := g ≠ 1 ∧ traceSq g = 4

/-- 1.3 A nontrivial element is *elliptic* if `tr²` is real and lies in `[0, 4)`. -/
def IsEllipticElt (g : PSL(2, ℂ)) : Prop :=
  g ≠ 1 ∧ ∃ r : ℝ, 0 ≤ r ∧ r < 4 ∧ traceSq g = r

/-- 1.3 An element is *loxodromic* if `tr²` is not in `[0, 4]`. -/
def IsLoxodromicElt (g : PSL(2, ℂ)) : Prop :=
  ∀ r : ℝ, 0 ≤ r → r ≤ 4 → traceSq g ≠ r

/-- 1.3 Classification: a nontrivial element of `PSL(2, ℂ)` is exactly one of elliptic,
parabolic and loxodromic, and parabolic elements have exactly one fixed point on `Ĉ`, elliptic
and loxodromic elements exactly two. -/
theorem ncard_fixedBy_of_isParabolicElt {g : PSL(2, ℂ)} (hg : IsParabolicElt g) :
    (MulAction.fixedBy Ĉ g).ncard = 1 := by
  sorry

theorem ncard_fixedBy_of_isLoxodromicElt {g : PSL(2, ℂ)} (hg : IsLoxodromicElt g) :
    (MulAction.fixedBy Ĉ g).ncard = 2 := by
  sorry

/-- 1.4 The translation length of `g`: `inf_{p ∈ ℍ³} d(p, g p)`. -/
def translationLength (g : PSL(2, ℂ)) : ℝ :=
  ⨅ p : ℍ³, dist p (g • p)

/-- 1.4 The trace determines the translation length: `|tr² g| + |tr² g − 4| = 4 cosh ℓ(g)`, the
points `cosh λ = tr²/2 − 1` lying on the ellipse with foci `±1` and semi-major axis `cosh ℓ`. -/
theorem norm_traceSq_add_norm_traceSq_sub_four (g : PSL(2, ℂ)) :
    ‖traceSq g‖ + ‖traceSq g - 4‖ = 4 * Real.cosh (translationLength g) := by
  sorry

/-- 1.5 **Jørgensen's inequality.** If `A, B ∈ SL(2, ℂ)` generate a discrete subgroup of
`PSL(2, ℂ)` with no finite orbit in `ℍ³ ∪ Ĉ` (non-elementary in Jørgensen's sense), then
`|tr² A − 4| + |tr [A, B] − 2| ≥ 1`. -/
theorem jorgensen_inequality (A B : SL(2, ℂ))
    (hdisc : DiscreteTopology (Subgroup.closure {(A : PSL(2, ℂ)), (B : PSL(2, ℂ))}))
    (hĈ : ∀ x : Ĉ,
      (MulAction.orbit (Subgroup.closure {(A : PSL(2, ℂ)), (B : PSL(2, ℂ))}) x).Infinite)
    (hℍ : ∀ p : ℍ³,
      (MulAction.orbit (Subgroup.closure {(A : PSL(2, ℂ)), (B : PSL(2, ℂ))}) p).Infinite) :
    1 ≤ ‖(A : Matrix (Fin 2) (Fin 2) ℂ).trace ^ 2 - 4‖ +
      ‖(A * B * A⁻¹ * B⁻¹ : SL(2, ℂ)).1.trace - 2‖ := by
  sorry

/-! ## Layer 2: limit sets and elementary groups -/

variable (Γ : Subgroup PSL(2, ℂ))

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: CoarseGeometryOfGroupsDictionary's `limitSet`, the
accumulation points in `Ĉ` of orbits in `Ĉ`, for the restricted action of `Γ`. -/
def limitSet : Set Ĉ := CoarseGeometryOfGroupsDictionary.limitSet Γ Ĉ

/-- 2.1 The domain of discontinuity `Ω(Γ) = Ĉ ∖ Λ(Γ)`. -/
def domainOfDiscontinuity : Set Ĉ := (limitSet Γ)ᶜ

/-- 2.1 For a discrete group the limit set is the set of accumulation points in `Ĉ` of an orbit
in `ℍ³`: here, `ξ ∈ Λ(Γ)` iff some sequence of pairwise distinct elements moves the base point
towards `ξ`, convergence `(w, t) → z ∈ ℂ` meaning `w → z, t → 0`, and `→ ∞` meaning
`‖w‖ + t → ∞`. -/
theorem mem_limitSet_iff_of_discrete [DiscreteTopology Γ] (z : ℂ) :
    (z : Ĉ) ∈ limitSet Γ ↔ ∃ γ : ℕ → Γ, Function.Injective γ ∧
      Tendsto (fun n => (((γ n : PSL(2, ℂ)) • UpperHalfSpace.basePoint : ℍ³) :
        WithLp 2 (ℂ × ℝ)).fst) atTop (𝓝 z) ∧
      Tendsto (fun n => UpperHalfSpace.height ((γ n : PSL(2, ℂ)) • UpperHalfSpace.basePoint : ℍ³))
        atTop (𝓝 0) := by
  sorry

/-- 2.1 The limit set of a discrete group is closed. -/
theorem isClosed_limitSet [DiscreteTopology Γ] : IsClosed (limitSet Γ) := by
  sorry

/-- 2.1 A discrete group acts properly discontinuously on its domain of discontinuity. -/
theorem properlyDiscontinuousSMul_domainOfDiscontinuity [DiscreteTopology Γ] :
    ∀ K : Set Ĉ, IsCompact K → K ⊆ domainOfDiscontinuity Γ →
      {γ : Γ | ((γ • ·) '' K ∩ K).Nonempty}.Finite := by
  sorry

/-- 2.2 A discrete group acts on `Ĉ` as a convergence group. -/
theorem isConvergenceAction [DiscreteTopology Γ] :
    CoarseGeometryOfGroupsDictionary.IsConvergenceAction Γ Ĉ := by
  sorry

/-- 2.3 A subgroup is *elementary* if its limit set has at most two points. -/
def IsElementary : Prop := (limitSet Γ).encard ≤ 2

/-- 2.3 A discrete group is elementary iff it is virtually abelian. -/
theorem isElementary_iff_virtually_abelian [DiscreteTopology Γ] :
    IsElementary Γ ↔ ∃ A : Subgroup Γ, A.FiniteIndex ∧ ∀ a ∈ A, ∀ b ∈ A, a * b = b * a := by
  sorry

/-- 2.4 The limit set of a discrete non-elementary group is perfect. -/
theorem perfect_limitSet [DiscreteTopology Γ] (h : ¬ IsElementary Γ) :
    Perfect (limitSet Γ) := by
  sorry

/-- 2.4 The limit set of a discrete group is all of `Ĉ` or has empty interior. -/
theorem limitSet_eq_univ_or_interior_eq_empty [DiscreteTopology Γ] :
    limitSet Γ = univ ∨ interior (limitSet Γ) = ∅ := by
  sorry

/-! ## Layer 4: geometric finiteness -/

/-- 4.1 A point `ξ` is a *conical limit point* if there are elements `γ_n` and points `a ≠ b`
with `γ_n ξ → a` and `γ_n y → b` for every `y ≠ ξ` (CoarseGeometryOfGroupsDictionary §5.2, for
the action on `Ĉ`). -/
def IsConicalLimitPoint (ξ : Ĉ) : Prop :=
  ∃ (γ : ℕ → Γ) (a b : Ĉ), a ≠ b ∧ Tendsto (fun n => γ n • ξ) atTop (𝓝 a) ∧
    ∀ y, y ≠ ξ → Tendsto (fun n => γ n • y) atTop (𝓝 b)

/-- 4.2 A *bounded parabolic point*: a limit point fixed by a parabolic element of `Γ` whose
stabilizer acts cocompactly on `Λ(Γ) ∖ {ξ}`. -/
def IsBoundedParabolicPoint (ξ : Ĉ) : Prop :=
  ξ ∈ limitSet Γ ∧ (∃ g ∈ Γ, IsParabolicElt g ∧ g • ξ = ξ) ∧
    ∃ K : Set Ĉ, IsCompact K ∧ K ⊆ limitSet Γ \ {ξ} ∧
      limitSet Γ \ {ξ} ⊆ ⋃ g ∈ MulAction.stabilizer Γ ξ, (g • ·) '' K

/-- 4.3 **Geometric finiteness**, in the Beardon–Maskit form: `Γ` is discrete and every limit
point is conical or bounded parabolic. The other forms are theorems of §4.3. -/
def IsGeometricallyFinite : Prop :=
  DiscreteTopology Γ ∧ ∀ ξ ∈ limitSet Γ, IsConicalLimitPoint Γ ξ ∨ IsBoundedParabolicPoint Γ ξ

/-- 5.1 **Convex cocompactness**: `Γ` is discrete and every limit point is conical. -/
def IsConvexCocompact : Prop :=
  DiscreteTopology Γ ∧ ∀ ξ ∈ limitSet Γ, IsConicalLimitPoint Γ ξ

/-- 4.3 Elementary discrete groups are geometrically finite. -/
theorem IsElementary.isGeometricallyFinite [DiscreteTopology Γ] (h : IsElementary Γ) :
    IsGeometricallyFinite Γ := by
  sorry

/-- 4.4 A discrete group of finite covolume is geometrically finite with limit set `Ĉ`. -/
theorem IsCofiniteKleinian.isGeometricallyFinite (h : Γ.IsCofiniteKleinian) :
    IsGeometricallyFinite Γ ∧ limitSet Γ = univ := by
  sorry

/-- 4.4 Geometrically finite groups are finitely generated. -/
theorem IsGeometricallyFinite.fg (h : IsGeometricallyFinite Γ) : Group.FG Γ := by
  sorry

/-- 5.1 Convex cocompact means: the orbit map of `Γ` with a finite word metric is a
quasi-isometric embedding into `ℍ³`. -/
theorem isConvexCocompact_iff_orbit_qi [DiscreteTopology Γ] {ι : Type*} [Finite ι]
    (P : Group.Generators Γ ι) :
    IsConvexCocompact Γ ↔ ∃ L C : ℝ, 1 ≤ L ∧ ∀ g h : Γ,
      (P.wordLength (g⁻¹ * h) : ℝ) / L - C ≤
        dist ((g : PSL(2, ℂ)) • UpperHalfSpace.basePoint : ℍ³)
          ((h : PSL(2, ℂ)) • UpperHalfSpace.basePoint) := by
  sorry

/-- 5.2 **Geometrically finite equals quasiconvex.** In a discrete cocompact group `Γ`
(`IsCofiniteKleinian` with no parabolic elements, equivalently compact quotient), a finitely
generated subgroup `H` is geometrically finite iff it is quasiconvex for some (every) finite
generating family `P` of `Γ`. -/
theorem isGeometricallyFinite_iff_isQuasiconvex (hΓ : Γ.IsCofiniteKleinian)
    (hpar : ∀ g ∈ Γ, ¬ IsParabolicElt g) {ι : Type*} [Finite ι] (P : Group.Generators Γ ι)
    (H : Subgroup Γ) (hH : H.FG) :
    IsGeometricallyFinite (H.map Γ.subtype) ↔
      ∃ K, CoarseGeometryOfGroupsDictionary.IsQuasiconvex P H K := by
  sorry

/-! ## Layer 7: measure of limit sets -/

/-- 7.4 **Ahlfors.** The limit set of a geometrically finite group is all of `Ĉ` or has
Lebesgue measure zero (measured on `ℂ`). -/
theorem IsGeometricallyFinite.limitSet_eq_univ_or_volume_eq_zero
    (h : IsGeometricallyFinite Γ) :
    limitSet Γ = univ ∨ volume ((↑) ⁻¹' limitSet Γ : Set ℂ) = 0 := by
  sorry

/-! ## Layer 10: quasi-Fuchsian groups -/

/-- 10.1 A *quasi-Fuchsian group*: a finitely generated discrete group whose limit set is a
Jordan curve, each of whose two complementary components is preserved by every element. -/
def IsQuasiFuchsian : Prop :=
  DiscreteTopology Γ ∧ Group.FG Γ ∧
    (∃ e : Circle → Ĉ, Continuous e ∧ Function.Injective e ∧ range e = limitSet Γ) ∧
    ∀ g ∈ Γ, ∀ z ∈ domainOfDiscontinuity Γ,
      connectedComponentIn (domainOfDiscontinuity Γ) (g • z) =
        connectedComponentIn (domainOfDiscontinuity Γ) z

/-- 10.3 A quasi-Fuchsian subgroup of a cocompact Kleinian group is quasiconvex in it (with
§5.2: quasi-Fuchsian groups are geometrically finite). -/
theorem IsQuasiFuchsian.isQuasiconvex (hΓ : Γ.IsCofiniteKleinian)
    (hpar : ∀ g ∈ Γ, ¬ IsParabolicElt g) {ι : Type*} [Finite ι] (P : Group.Generators Γ ι)
    (H : Subgroup Γ) (hH : IsQuasiFuchsian (H.map Γ.subtype)) :
    ∃ K, CoarseGeometryOfGroupsDictionary.IsQuasiconvex P H K := by
  sorry

/-! ## Layer 11: Patterson–Sullivan theory -/

/-- 11.1 The critical exponent: the abscissa of convergence of the Poincaré series
`∑_{γ ∈ Γ} e^{−s d(o, γ o)}`, as an infimum in `[0, ∞]` (`⊤` when the series never converges,
which does not happen for discrete groups). -/
def criticalExponent : ℝ≥0∞ :=
  ⨅ (s : ℝ≥0) (_ : Summable fun γ : Γ =>
      Real.exp (-(s : ℝ) * dist (UpperHalfSpace.basePoint : ℍ³)
        ((γ : PSL(2, ℂ)) • UpperHalfSpace.basePoint))), (s : ℝ≥0∞)

/-- 11.1 The critical exponent of a discrete group is at most `2`. -/
theorem criticalExponent_le_two [DiscreteTopology Γ] : criticalExponent Γ ≤ 2 := by
  sorry

/-- 11.3 **Sullivan.** For a non-elementary convex cocompact group, the critical exponent is the
Hausdorff dimension of the limit set, measured on `ℂ` after removing `∞`. -/
theorem IsConvexCocompact.criticalExponent_eq_dimH (h : IsConvexCocompact Γ)
    (hne : ¬ IsElementary Γ) :
    criticalExponent Γ = dimH ((↑) ⁻¹' limitSet Γ : Set ℂ) := by
  sorry

/-- 11.5 **Bowen.** The limit set of a quasi-Fuchsian group without parabolic elements whose
limit set is not a round circle has Hausdorff dimension strictly greater than `1`. -/
theorem IsQuasiFuchsian.one_lt_dimH (h : IsQuasiFuchsian Γ) (hpar : ∀ g ∈ Γ, ¬ IsParabolicElt g)
    (hcirc : ¬ ∃ g : PSL(2, ℂ),
      g • limitSet Γ = ((↑) : ℂ → Ĉ) '' range ((↑) : ℝ → ℂ) ∪ {OnePoint.infty}) :
    1 < dimH ((↑) ⁻¹' limitSet Γ : Set ℂ) := by
  sorry

end

end TauCetiRoadmap.GeometricallyFiniteKleinianGroups
