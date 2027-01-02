import Mathlib
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Covolume
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.Distance
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.ProperAction
import TauCeti.Topology.Compactification.OnePoint.ProjectiveLine
import TauCeti.Geometry.Manifold.Instances.OnePoint.ContinuousSMul
import TauCeti.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup.FinTwo
import TauCeti.Topology.JordanCurve.Basic

/-!
# Geometrically finite Kleinian groups: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need, each with a real body: the trace classification and Jørgensen's
inequality, limit sets and elementary groups, conical and bounded parabolic limit points,
geometric finiteness in the Beardon–Maskit form, convex cocompactness, finite presentation,
geometric finiteness equals quasiconvexity in cocompact groups, Ahlfors' measure theorem, Klein's
and Maskit's first combination theorem, the characterizations of Schottky groups, quasi-Fuchsian
groups, the critical exponent, and the theorems of Sullivan, Bishop–Jones, Bowen and Beardon.

The action of `PSL(2, ℂ)` on `Ĉ = OnePoint ℂ` is Tau Ceti's `OnePoint.instMulActionPSL`, with its
continuity `OnePoint.instContinuousSMulPSL`; parabolic elements are Tau Ceti's
`Matrix.ProjectiveSpecialLinearGroup.IsParabolic`; hyperbolic space `ℍ³` is Tau Ceti's
`TauCeti.UpperHalfSpace ℂ` with its Möbius action and metric. The limit set, the space of distinct
triples and quasiconvexity are restated here, for the action of a subgroup of `PSL(2, ℂ)` on `Ĉ`,
from the definitions of CoarseGeometryOfGroupsDictionary §§4.2 and 5.1, which owns them.

Headline theorems of the README that are not stated here, and what each lacks at the pins:

- the equivalent forms (2)–(5) of geometric finiteness (§4.3), the thick part of the convex core
  (§3.2) and Marden's theorem (§6.2): convex hulls in `ℍ³` of subsets of `Ĉ`, the convex core, and
  the Kleinian manifold `(ℍ³ ∪ Ω(Γ))/Γ` as a `3`-manifold with boundary;
- the boundary forms of §§5.1–5.2 (`∂Γ ≃ₜ Λ(Γ)`, and `∂Γ ≃ₜ Ĉ` for cocompact `Γ`): the Gromov
  boundary of a hyperbolic group (the orbit-map form of §5.1 is stated);
- relative hyperbolicity of geometrically finite groups with Bowditch boundary `Λ(Γ)` (§5.3):
  relatively hyperbolic pairs and Bowditch boundaries;
- Bers' area inequality and Ahlfors' finiteness theorem (§§7.2–7.3): the Riemann-orbifold
  structure of `Ω(Γ)/Γ`, finite type and hyperbolic area;
- the second combination theorem (§8.1): the conjugation `f H₁ f⁻¹ = H₂` as an isomorphism of
  subgroups of `Γ₁`, the datum of Mathlib's `HNNExtension`, which the statement would have to build;
- quasiconformal deformations, holomorphic motions, the quasiconformal form of quasi-Fuchsian
  groups and the quantitative local-to-global criterion (§§9.1–9.2, 10.1, 10.4): quasiconformal
  maps of the sphere (TeichmullerGeometry §7.4);
- Marden–Sullivan stability and the qualitative local-to-global criterion (§§9.3, 10.4): a
  topology on `Hom(Γ, PSL(2, ℂ))`, which Mathlib does not put on monoid homomorphisms;
- Bers' simultaneous uniformization (§10.2): Teichmüller spaces of closed surfaces;
- Patterson–Sullivan measures, the shadow lemma, ergodicity, the global measure formula and the
  Hausdorff measure statements of §§11.2–11.6: conformal densities, and the chordal metric on
  `Ĉ` for Hausdorff measures (the Hausdorff dimensions stated below do not depend on it).
-/

namespace TauCetiRoadmap.GeometricallyFiniteKleinianGroups

open Set Filter Topology MeasureTheory Matrix TauCeti
open scoped MatrixGroups ENNReal NNReal Pointwise

noncomputable section

/-- The Riemann sphere `Ĉ = ℂ ∪ {∞}`. -/
scoped notation "Ĉ" => OnePoint ℂ

/-- Hyperbolic `3`-space, Tau Ceti's upper half-space model over `ℂ`. -/
scoped notation "ℍ³" => TauCeti.UpperHalfSpace ℂ

/-! ## Layer 1: Möbius geometry -/

/-- 1.3 The square of the trace is well defined on `PSL(2, ℂ)`: the two lifts of an element differ
by a central scalar `r` with `r² = 1`. -/
def traceSq (g : PSL(2, ℂ)) : ℂ :=
  Quotient.liftOn' g (fun A : SL(2, ℂ) => (A : Matrix (Fin 2) (Fin 2) ℂ).trace ^ 2) (by
    rintro A B h
    obtain ⟨r, hr, hrA⟩ :=
      Matrix.SpecialLinearGroup.mem_center_iff.mp (QuotientGroup.leftRel_apply.mp h)
    have hB : (B : Matrix (Fin 2) (Fin 2) ℂ) =
        (A : Matrix (Fin 2) (Fin 2) ℂ) * scalar (Fin 2) r := by
      rw [show B = A * (A⁻¹ * B) by group, Matrix.SpecialLinearGroup.coe_mul, ← hrA]
    simp only [Fintype.card_fin] at hr
    simp only [hB, Matrix.trace_fin_two, scalar_apply, Matrix.mul_diagonal]
    linear_combination
      -((A : Matrix (Fin 2) (Fin 2) ℂ) 0 0 + (A : Matrix (Fin 2) (Fin 2) ℂ) 1 1) ^ 2 * hr)

/-- 1.3 Tau Ceti's `Matrix.ProjectiveSpecialLinearGroup.IsParabolic` (the class of a non-scalar
matrix with zero discriminant) is the condition `g ≠ 1 ∧ tr² g = 4`. -/
theorem isParabolic_iff_traceSq (g : PSL(2, ℂ)) :
    ProjectiveSpecialLinearGroup.IsParabolic g ↔ g ≠ 1 ∧ traceSq g = 4 := by
  sorry

/-- 1.3 An element is *loxodromic* if `tr²` is not in `[0, 4]`. -/
def IsLoxodromicElt (g : PSL(2, ℂ)) : Prop :=
  ∀ r : ℝ, 0 ≤ r → r ≤ 4 → traceSq g ≠ r

/-- 1.3 A parabolic element has exactly one fixed point on `Ĉ`. -/
theorem ncard_fixedBy_of_isParabolic {g : PSL(2, ℂ)}
    (hg : ProjectiveSpecialLinearGroup.IsParabolic g) :
    (MulAction.fixedBy Ĉ g).ncard = 1 := by
  sorry

/-- 1.3 A loxodromic element has exactly two fixed points on `Ĉ`. -/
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

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: the points of `Ĉ` that are accumulation points of some orbit
of `Γ` in `Ĉ`. This is CoarseGeometryOfGroupsDictionary §5.1's limit set, for the restricted
action of `Γ` on `Ĉ`. -/
def limitSet : Set Ĉ := {x | ∃ y : Ĉ, AccPt x (𝓟 (MulAction.orbit Γ y))}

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

/-- 2.2 The space of distinct triples of `Ĉ`, the injective maps `Fin 3 → Ĉ`, a set preserved by
`Γ`, with the subspace topology of `Ĉ × Ĉ × Ĉ` (CoarseGeometryOfGroupsDictionary §5.1's space of
distinct triples, for the action of `Γ` on `Ĉ`). -/
def distinctTriples : SubMulAction Γ (Fin 3 → Ĉ) where
  carrier := {t | Function.Injective t}
  smul_mem' g _ ht := (MulAction.injective g).comp ht

/-- 2.2 A discrete group acts on `Ĉ` as a convergence group: its action on the space of distinct
triples is properly discontinuous (CoarseGeometryOfGroupsDictionary §5.1's convergence
actions). -/
theorem properlyDiscontinuousSMul_distinctTriples [DiscreteTopology Γ] :
    ProperlyDiscontinuousSMul Γ (distinctTriples Γ) := by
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
  ξ ∈ limitSet Γ ∧ (∃ g ∈ Γ, ProjectiveSpecialLinearGroup.IsParabolic g ∧ g • ξ = ξ) ∧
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

/-- 4.4 Geometrically finite groups are finitely presented (through a convex fundamental
polyhedron with finitely many faces and Poincaré's theorem, §3.4). -/
theorem IsGeometricallyFinite.isFinitelyPresented (h : IsGeometricallyFinite Γ) :
    Group.IsFinitelyPresented Γ := by
  sorry

/-! ## Layer 5: coarse geometry -/

/-- 5.1 Convex cocompact means: the orbit map of `Γ` with a finite word metric is a
quasi-isometric embedding into `ℍ³`. -/
theorem isConvexCocompact_iff_orbit_qi [DiscreteTopology Γ] {ι : Type*} [Finite ι]
    (P : Group.Generators Γ ι) :
    IsConvexCocompact Γ ↔ ∃ L C : ℝ, 1 ≤ L ∧ ∀ g h : Γ,
      (P.wordLength (g⁻¹ * h) : ℝ) / L - C ≤
        dist ((g : PSL(2, ℂ)) • UpperHalfSpace.basePoint : ℍ³)
          ((h : PSL(2, ℂ)) • UpperHalfSpace.basePoint) := by
  sorry

/-- 5.2 A subgroup `H` of a group `G` is *`K`-quasiconvex* for a generating family `P` of `G` if,
for every geodesic word whose product lies in `H`, every prefix product lies within word distance
`K` of `H`. This restates CoarseGeometryOfGroupsDictionary §4.2's quasiconvexity, which owns it. -/
def IsQuasiconvex {G ι : Type*} [Group G] (P : Group.Generators G ι) (H : Subgroup G) (K : ℝ) :
    Prop :=
  ∀ l : List (ι × Bool), P.IsGeodesic l → P.wordProd l ∈ H →
    ∀ k : ℕ, ∃ h ∈ H, (P.wordLength ((P.wordProd (l.take k))⁻¹ * h) : ℝ) ≤ K

/-- 5.2 **Geometrically finite equals quasiconvex.** In a discrete cocompact group `Γ`
(`IsCofiniteKleinian` with no parabolic elements, equivalently compact quotient), a finitely
generated subgroup `H` is geometrically finite iff it is quasiconvex for some (every) finite
generating family `P` of `Γ`. -/
theorem isGeometricallyFinite_iff_isQuasiconvex (hΓ : Γ.IsCofiniteKleinian)
    (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g) {ι : Type*} [Finite ι]
    (P : Group.Generators Γ ι)
    (H : Subgroup Γ) (hH : H.FG) :
    IsGeometricallyFinite (H.map Γ.subtype) ↔ ∃ K, IsQuasiconvex P H K := by
  sorry

/-! ## Layer 7: measure of limit sets -/

/-- 7.4 **Ahlfors.** The limit set of a geometrically finite group is all of `Ĉ` or has
Lebesgue measure zero (measured on `ℂ`). -/
theorem IsGeometricallyFinite.limitSet_eq_univ_or_volume_eq_zero
    (h : IsGeometricallyFinite Γ) :
    limitSet Γ = univ ∨ volume ((↑) ⁻¹' limitSet Γ : Set ℂ) = 0 := by
  sorry

/-! ## Layer 8: combination theorems and Schottky groups -/

/-- 8.1 A set `B ⊆ Ĉ` is *precisely invariant under `H` in `G`*: every element of `H` preserves
`B`, and every element of `G` outside `H` moves `B` off itself. -/
def IsPreciselyInvariant (G H : Subgroup PSL(2, ℂ)) (B : Set Ĉ) : Prop :=
  (∀ h ∈ H, h • B = B) ∧ ∀ g ∈ G, g ∉ H → Disjoint (g • B) B

/-- 8.1 **The first combination theorem** (Klein; Maskit). Let `Γ 0, Γ 1` be Kleinian groups
with common subgroup `H = Γ 0 ⊓ Γ 1`, and let a Jordan curve `C ⊆ Ĉ` bound the two discs
`B 0, B 1` (two distinct components of `Ĉ ∖ C`), with `B 1` precisely invariant under `H` in
`Γ 0` and `B 0` precisely invariant under `H` in `Γ 1`, and with `C` meeting
`Ω(Γ 0) ∩ Ω(Γ 1)`. Then `Γ 0 ⊔ Γ 1` is discrete, the natural map from the amalgamated product
`Γ 0 *_H Γ 1` onto it is an isomorphism, and it is geometrically finite when `Γ 0` and `Γ 1`
are. -/
theorem first_combination (Γ : Fin 2 → Subgroup PSL(2, ℂ)) [∀ i, DiscreteTopology (Γ i)]
    (C : Set Ĉ) (hC : TauCeti.IsJordanCurve C) (B : Fin 2 → Set Ĉ)
    (hB : ∀ i, ∃ z ∈ Cᶜ, B i = connectedComponentIn Cᶜ z) (hB01 : B 0 ≠ B 1)
    (hpi₀ : IsPreciselyInvariant (Γ 0) (⨅ i, Γ i) (B 1))
    (hpi₁ : IsPreciselyInvariant (Γ 1) (⨅ i, Γ i) (B 0))
    (hΩ : (C ∩ domainOfDiscontinuity (Γ 0) ∩ domainOfDiscontinuity (Γ 1)).Nonempty) :
    DiscreteTopology ↥(⨆ i, Γ i) ∧
      Function.Bijective
        (Monoid.PushoutI.lift (φ := fun i => Subgroup.inclusion (iInf_le Γ i))
          (fun i => Subgroup.inclusion (le_iSup Γ i))
          (Subgroup.inclusion ((iInf_le Γ 0).trans (le_iSup Γ 0))) (fun _ => rfl)) ∧
      ((∀ i, IsGeometricallyFinite (Γ i)) → IsGeometricallyFinite (⨆ i, Γ i)) := by
  sorry

/-- 8.2 `Γ` is a *Schottky group of rank `n`*: it is generated by `g₁, …, g_n` for which there are
`2n` pairwise disjoint Jordan curves `C₁, C₁', …, C_n, C_n'` bounding a common domain `D` (a
connected open set whose frontier is their union) with `g_i(C_i) = C_i'` and `g_i(D) ∩ D = ∅`. -/
def IsSchottky (n : ℕ) : Prop :=
  ∃ (g : Fin n → PSL(2, ℂ)) (C : Fin n ⊕ Fin n → Set Ĉ) (D : Set Ĉ),
    Γ = Subgroup.closure (range g) ∧ (∀ j, TauCeti.IsJordanCurve (C j)) ∧
      Pairwise (Function.onFun Disjoint C) ∧ IsOpen D ∧ IsConnected D ∧ frontier D = ⋃ j, C j ∧
      ∀ i, g i • C (.inl i) = C (.inr i) ∧ Disjoint (g i • D) D

/-- 8.2 **Schottky groups are the free convex cocompact groups**: a Kleinian group is a Schottky
group iff it is free of finite rank and convex cocompact. -/
theorem exists_isSchottky_iff [DiscreteTopology Γ] :
    (∃ n, IsSchottky Γ n) ↔
      (∃ n, Nonempty (Γ ≃* FreeGroup (Fin n))) ∧ IsConvexCocompact Γ := by
  sorry

/-- 8.2 **Maskit's characterization.** A Kleinian group that is free of finite rank, purely
loxodromic and has a nonempty domain of discontinuity is a Schottky group. -/
theorem exists_isSchottky_of_free [DiscreteTopology Γ]
    (hfree : ∃ n, Nonempty (Γ ≃* FreeGroup (Fin n)))
    (hlox : ∀ g ∈ Γ, g ≠ 1 → IsLoxodromicElt g)
    (hΩ : (domainOfDiscontinuity Γ).Nonempty) :
    ∃ n, IsSchottky Γ n := by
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
    (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g) {ι : Type*} [Finite ι]
    (P : Group.Generators Γ ι)
    (H : Subgroup Γ) (hH : IsQuasiFuchsian (H.map Γ.subtype)) :
    ∃ K, IsQuasiconvex P H K := by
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

/-- 11.4 **Bishop–Jones.** For every non-elementary discrete group, the critical exponent is the
Hausdorff dimension of the set of conical limit points, measured on `ℂ` after removing `∞`. -/
theorem criticalExponent_eq_dimH_conical [DiscreteTopology Γ] (hne : ¬ IsElementary Γ) :
    criticalExponent Γ = dimH ((↑) ⁻¹' {ξ : Ĉ | IsConicalLimitPoint Γ ξ} : Set ℂ) := by
  sorry

/-- 11.5 **Bowen.** The limit set of a quasi-Fuchsian group without parabolic elements whose
limit set is not a round circle has Hausdorff dimension strictly greater than `1`. -/
theorem IsQuasiFuchsian.one_lt_dimH (h : IsQuasiFuchsian Γ)
    (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g)
    (hcirc : ¬ ∃ g : PSL(2, ℂ),
      g • limitSet Γ = ((↑) : ℂ → Ĉ) '' range ((↑) : ℝ → ℂ) ∪ {OnePoint.infty}) :
    1 < dimH ((↑) ⁻¹' limitSet Γ : Set ℂ) := by
  sorry

/-- 11.6 **Beardon's inequality.** In a non-elementary geometrically finite group, the stabilizer
`Γ_ξ` of a parabolic fixed point `ξ` has critical exponent strictly smaller than that of `Γ`.
Since `δ(Γ_ξ) = k/2` for `ξ` of rank `k` (§11.1), this is `δ(Γ) > k/2`. -/
theorem IsGeometricallyFinite.criticalExponent_stabilizer_lt (h : IsGeometricallyFinite Γ)
    (hne : ¬ IsElementary Γ) {ξ : Ĉ}
    (hξ : ∃ g ∈ Γ, ProjectiveSpecialLinearGroup.IsParabolic g ∧ g • ξ = ξ) :
    criticalExponent (Γ ⊓ MulAction.stabilizer PSL(2, ℂ) ξ) < criticalExponent Γ := by
  sorry

end

end TauCetiRoadmap.GeometricallyFiniteKleinianGroups
