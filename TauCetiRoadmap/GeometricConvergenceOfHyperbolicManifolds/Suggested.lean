import Mathlib
import TauCeti.Topology.Compactification.OnePoint.ProjectiveLine
import TauCeti.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup.FinTwo
import TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested
import TauCetiRoadmap.KleinianGroups.Suggested

/-!
# Geometric convergence of hyperbolic manifolds: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`, and
these declarations are suggested forms, not a checklist. They pin the Chabauty topology on closed
sets and closed subgroups, limits of discrete subgroups of `PSL(2, ℂ)`, the representation space
`Hom(G, PSL(2, ℂ))` with `D(G)` and `AH(G)`, the quotient metric on `ℍ³/Γ`, the real length
spectrum `σ` and its lexicographic order, the number of cusps, and state the
headline theorems of Layers 1–3, 5 and 6 against KleinianGroups' carriers (`ℍ³`, the action of
`PSL(2, ℂ)`, `IsTorsionFreeKleinian`, `IsCofinite`, `covolume`, `hyperbolicVolumes`), which are
imported from `TauCetiRoadmap.KleinianGroups.Suggested`.

Every definition has a real body; the metric on the quotient `ℍ³/Γ` is a real definition whose
axioms are `sorry`-proved obligations. The two definitions of pointed Gromov–Hausdorff convergence
are copied verbatim from the LengthSpacesAndPointedLimitsDictionary roadmap (TauCetiRoadmap PR
6314, its §1.1), and the trace, translation length, limit set and elementary groups from the
GeometricallyFiniteKleinianGroups roadmap (an open TauCetiRoadmap PR), which own them.

Not represented here, because their carriers are not in Tau Ceti: the Dehn filling statements of
Layer 4 (cusped manifolds with compact cores, slopes, the deformation space and its completions
are the GeometricTopologyPartII roadmap's), hyperbolic manifolds with totally geodesic boundary
(§5.3), and the topological form of Jørgensen's compactness theorem (§6.2). Their consequences for
groups and volumes are stated below; §6.2 is stated in its group form.
-/

namespace TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

open MeasureTheory Matrix MulAction Filter Topology Set Metric TauCetiRoadmap.KleinianGroups
open TopologicalSpace (Closeds)
open scoped MatrixGroups ENNReal

noncomputable section

universe u v

/-! ## Copied from LengthSpacesAndPointedLimitsDictionary (TauCetiRoadmap PR 6314), its §1.1

LengthSpacesAndPointedLimitsDictionary owns these two definitions; they are copied verbatim from
its `Suggested.lean` until that roadmap is in Tau Ceti. -/

section PointedGH

/-- 1.1: `f` is an `(R, ε)`-approximation from `(X, p)` to `(Y, q)`: it sends `p` to `q`, its
distortion on the closed ball `B̄(p, R)` is at most `ε`, and every point of `B̄(q, R − ε)` lies in
the closed `ε`-thickening of the image of `B̄(p, R)`. The values of `f` off `B̄(p, R)` play no
role. -/
def IsPointedApprox {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y] (p : X) (q : Y)
    (R ε : ℝ) (f : X → Y) : Prop :=
  f p = q ∧
    (∀ x ∈ closedBall p R, ∀ x' ∈ closedBall p R, |dist (f x) (f x') - dist x x'| ≤ ε) ∧
    closedBall q (R - ε) ⊆ cthickening ε (f '' closedBall p R)

/-- 1.1: a family of pointed metric spaces `(X i, p i)` converges to `(Y, q)` along the filter `l`
in the pointed Gromov–Hausdorff sense if for all `R > 0` and `ε > 0`, for `l`-eventually every
`i`, there is an `(R, ε)`-approximation from `(X i, p i)` to `(Y, q)` (Gigli–Mondino–Savaré,
Definition 3.24, without its measure clause). -/
def PointedGHConverges {ι : Type*} (l : Filter ι) (X : ι → Type u) [∀ i, MetricSpace (X i)]
    (p : ∀ i, X i) (Y : Type v) [MetricSpace Y] (q : Y) : Prop :=
  ∀ R > 0, ∀ ε > 0, ∀ᶠ i in l, ∃ f : X i → Y, IsPointedApprox (p i) q R ε f

end PointedGH

/-! ## Copied from GeometricallyFiniteKleinianGroups (an open TauCetiRoadmap PR), its §§1.3, 1.4,
2.1 and 2.3

GeometricallyFiniteKleinianGroups owns these declarations; they are copied verbatim from its
`Suggested.lean` until that roadmap is in Tau Ceti. Parabolic elements are Tau Ceti's
`Matrix.ProjectiveSpecialLinearGroup.IsParabolic` and the action on `Ĉ` is Tau Ceti's
`OnePoint.instMulActionPSL`, as there. Here `translationLength` elaborates over KleinianGroups'
action on `ℍ³`, there over Tau Ceti's Möbius action on `TauCeti.UpperHalfSpace ℂ`; README §5.1
proves that the two actions agree, so the two copies are the same function. -/

section GeometricallyFinite

/-- The Riemann sphere `Ĉ = ℂ ∪ {∞}`. -/
scoped notation "Ĉ" => OnePoint ℂ

/-- 1.3 The square of the trace is well defined on `PSL(2, ℂ)`. -/
def traceSq (g : PSL(2, ℂ)) : ℂ :=
  Quotient.liftOn' g (fun A : SL(2, ℂ) => (A : Matrix (Fin 2) (Fin 2) ℂ).trace ^ 2) (by
    rintro A B h
    sorry)

/-- 1.4 The translation length of `g`: `inf_{p ∈ ℍ³} d(p, g p)`. -/
def translationLength (g : PSL(2, ℂ)) : ℝ :=
  ⨅ p : ℍ³, dist p (g • p)

variable (Γ : Subgroup PSL(2, ℂ))

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: CoarseGeometryOfGroupsDictionary's `limitSet`, the
accumulation points in `Ĉ` of orbits in `Ĉ`, for the restricted action of `Γ`. -/
def limitSet : Set Ĉ := CoarseGeometryOfGroupsDictionary.limitSet Γ Ĉ

/-- 2.3 A subgroup is *elementary* if its limit set has at most two points. -/
def IsElementary : Prop := (limitSet Γ).encard ≤ 2

end GeometricallyFinite

/-! ## Layer 1: the Chabauty topology -/

section Chabauty

variable (X : Type*) [TopologicalSpace X]

/-- 1.1: the map `F ↦ F ∪ {∞}` from closed subsets of `X` to subsets of the one-point
compactification, along which the Chabauty topology is induced from the Vietoris topology. -/
def chabautyEmbedding (F : Closeds X) : Set (OnePoint X) :=
  insert OnePoint.infty ((↑) '' (F : Set X))

/-- 1.1: the closed subsets of `X` with the Chabauty (Fell) topology. A type synonym, because
Mathlib puts the Hausdorff-distance topology on `Closeds X` for (e)metric `X`. -/
def ChabautySpace : Type _ := Closeds X

/-- 1.1: the identification of `ChabautySpace X` with `Closeds X`. -/
def ChabautySpace.equiv : ChabautySpace X ≃ Closeds X := Equiv.refl _

instance : TopologicalSpace (ChabautySpace X) :=
  TopologicalSpace.induced (fun F => chabautyEmbedding X ((ChabautySpace.equiv X) F))
    (TopologicalSpace.vietoris (α := OnePoint X))

variable {X}

/-- 1.1: the sets of closed sets missing a compact set are open (`X` Hausdorff, so that `C` is
closed and its complement in `OnePoint X` is open). -/
theorem isOpen_setOf_disjoint [T2Space X] {C : Set X} (hC : IsCompact C) :
    IsOpen {F : ChabautySpace X | Disjoint ((ChabautySpace.equiv X F : Closeds X) : Set X) C} := by
  sorry

/-- 1.1: the sets of closed sets meeting an open set are open. -/
theorem isOpen_setOf_inter_nonempty {U : Set X} (hU : IsOpen U) :
    IsOpen {F : ChabautySpace X |
      (((ChabautySpace.equiv X F : Closeds X) : Set X) ∩ U).Nonempty} := by
  sorry

/-- 1.1: the Chabauty space of a locally compact Hausdorff space is compact. -/
theorem compactSpace_chabautySpace [T2Space X] [LocallyCompactSpace X] :
    CompactSpace (ChabautySpace X) := by
  sorry

/-- 1.1: the Chabauty space of a locally compact Hausdorff space is Hausdorff. -/
theorem t2Space_chabautySpace [T2Space X] [LocallyCompactSpace X] :
    T2Space (ChabautySpace X) := by
  sorry

/-- 1.1, the Kuratowski criterion on a proper metric space: `F n → E` iff every point of `E` is
eventually approximated by points of `F n`, and every subsequential limit of points of the `F n`
lies in `E`. -/
theorem tendsto_chabauty_iff {Y : Type*} [MetricSpace Y] [ProperSpace Y]
    {F : ℕ → ChabautySpace Y} {E : ChabautySpace Y} :
    Tendsto F atTop (𝓝 E) ↔
      (∀ x ∈ ((ChabautySpace.equiv Y E : Closeds Y) : Set Y), ∀ ε > 0, ∀ᶠ n in atTop,
          ∃ y ∈ ((ChabautySpace.equiv Y (F n) : Closeds Y) : Set Y), dist x y < ε) ∧
      (∀ φ : ℕ → ℕ, StrictMono φ → ∀ y : ℕ → Y,
          (∀ n, y n ∈ ((ChabautySpace.equiv Y (F (φ n)) : Closeds Y) : Set Y)) →
          ∀ z, Tendsto y atTop (𝓝 z) → z ∈ ((ChabautySpace.equiv Y E : Closeds Y) : Set Y)) := by
  sorry

end Chabauty

section ClosedSubgroups

variable (G : Type*) [Group G] [TopologicalSpace G]

/-- 1.2: the closed subgroups of a topological group. -/
def ClosedSubgroups : Type _ := {H : Subgroup G // IsClosed (H : Set G)}

variable {G}

/-- 1.2: a closed subgroup as a point of the Chabauty space. -/
def ClosedSubgroups.toChabauty (H : ClosedSubgroups G) : ChabautySpace G :=
  (ChabautySpace.equiv G).symm ⟨(H.1 : Set G), H.2⟩

instance : TopologicalSpace (ClosedSubgroups G) :=
  TopologicalSpace.induced ClosedSubgroups.toChabauty inferInstance

/-- 1.2: a discrete subgroup of a Hausdorff group, as a closed subgroup. -/
def ClosedSubgroups.ofDiscrete [T2Space G] [IsTopologicalGroup G] (Γ : Subgroup G)
    [DiscreteTopology Γ] : ClosedSubgroups G :=
  ⟨Γ, Subgroup.isClosed_of_discreteTopology⟩

/-- 1.2 (Thurston, Proposition 9.1.6): the space of closed subgroups of a locally compact
Hausdorff group is compact. -/
theorem compactSpace_closedSubgroups [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G] :
    CompactSpace (ClosedSubgroups G) := by
  sorry

/-- 1.2 (Thurston, Proposition 9.1.5): if representations converge pointwise and the closures of
their images converge, the image of the limit lies in the limit. -/
theorem range_le_of_tendsto [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    {Γ' : Type*} [Group Γ'] {ρ : ℕ → Γ' →* G} {ρ₀ : Γ' →* G}
    (hρ : ∀ g, Tendsto (fun n => ρ n g) atTop (𝓝 (ρ₀ g)))
    {H : ℕ → ClosedSubgroups G} (hH : ∀ n, (H n).1 = (ρ n).range.topologicalClosure)
    {L : ClosedSubgroups G} (hL : Tendsto H atTop (𝓝 L)) :
    ρ₀.range ≤ L.1 := by
  sorry

end ClosedSubgroups

section LimitsOfDiscrete

/-- 1.3 item 2: a Chabauty limit of Kleinian groups with no invariant pair (a nonempty subset of
`Ĉ` with at most two points that it preserves) is discrete. -/
theorem discreteTopology_of_tendsto
    {Γs : ℕ → ClosedSubgroups PSL(2, ℂ)} (hΓs : ∀ n, DiscreteTopology (Γs n).1)
    {Γ : ClosedSubgroups PSL(2, ℂ)} (h : Tendsto Γs atTop (𝓝 Γ))
    (hΓ : ¬ ∃ F : Set Ĉ, F.Nonempty ∧ F.encard ≤ 2 ∧ ∀ γ ∈ Γ.1, ∀ z ∈ F, γ • z ∈ F) :
    DiscreteTopology Γ.1 := by
  sorry

/-- 1.3 item 4: a discrete Chabauty limit of torsion-free groups is torsion free. -/
theorem torsionFree_of_tendsto
    {Γs : ℕ → ClosedSubgroups PSL(2, ℂ)}
    (htf : ∀ n, ∀ g ∈ (Γs n).1, IsOfFinOrder g → g = 1)
    {Γ : ClosedSubgroups PSL(2, ℂ)} (h : Tendsto Γs atTop (𝓝 Γ)) [DiscreteTopology Γ.1] :
    ∀ g ∈ Γ.1, IsOfFinOrder g → g = 1 := by
  sorry

end LimitsOfDiscrete

/-! ## Layer 2: representations and algebraic convergence -/

section Representations

variable (G : Type*) [Group G]

/-- 2.1: `Hom(G, PSL(2, ℂ))`, with the topology of pointwise convergence. -/
def RepSpace : Type _ := G →* PSL(2, ℂ)

/-- 2.1: a point of the representation space as a homomorphism. -/
def RepSpace.toHom {G : Type*} [Group G] : RepSpace G → (G →* PSL(2, ℂ)) := id

instance : TopologicalSpace (RepSpace G) :=
  TopologicalSpace.induced (fun ρ : RepSpace G => (RepSpace.toHom ρ : G → PSL(2, ℂ)))
    Pi.topologicalSpace

/-- 2.1: `D(G)`, the discrete faithful representations. -/
def discreteFaithful : Set (RepSpace G) :=
  {ρ | Function.Injective (RepSpace.toHom ρ) ∧
    DiscreteTopology (RepSpace.toHom ρ).range}

/-- A virtually abelian group: one with an abelian subgroup of finite index. -/
def IsVirtuallyAbelian : Prop :=
  ∃ H : Subgroup G, H.FiniteIndex ∧ ∀ a ∈ H, ∀ b ∈ H, a * b = b * a

/-- 2.1: conjugate representations. -/
def conjSetoid : Setoid (RepSpace G) where
  r ρ σ := ∃ g : PSL(2, ℂ), ∀ x, (RepSpace.toHom σ) x = g * (RepSpace.toHom ρ) x * g⁻¹
  iseqv := by
    refine ⟨fun ρ => ⟨1, fun x => by simp⟩, ?_, ?_⟩
    · rintro ρ σ ⟨g, hg⟩
      exact ⟨g⁻¹, fun x => by rw [hg x]; group⟩
    · rintro ρ σ τ ⟨g, hg⟩ ⟨h, hh⟩
      exact ⟨h * g, fun x => by rw [hh x, hg x]; group⟩

/-- 2.1: `AH(G)`, the discrete faithful representations up to conjugacy, with the quotient
topology. -/
def AH : Type _ :=
  Quotient ((conjSetoid G).comap ((↑) : discreteFaithful G → RepSpace G))

instance : TopologicalSpace (AH G) :=
  inferInstanceAs (TopologicalSpace (Quotient _))

variable {G}

/-- 2.1: for `G` generated by a finite tuple `s`, evaluation on `s` is a closed embedding. -/
theorem isClosedEmbedding_eval {k : ℕ} (s : Fin k → G)
    (hs : Subgroup.closure (Set.range s) = ⊤) :
    Topology.IsClosedEmbedding (fun ρ : RepSpace G => fun i => (RepSpace.toHom ρ) (s i)) := by
  sorry

/-- 2.2 (Jørgensen; Chuckrow): for `G` finitely generated and not virtually abelian, `D(G)` is
closed. -/
theorem isClosed_discreteFaithful [Group.FG G]
    (hG : ¬ IsVirtuallyAbelian G) : IsClosed (discreteFaithful G) := by
  sorry

/-- 2.2 item 1 (Jørgensen): algebraic limits of representations with discrete non-elementary
images have discrete non-elementary image. -/
theorem discrete_nonelementary_of_tendsto [Group.FG G]
    {ρ : ℕ → RepSpace G} {ρ₀ : RepSpace G}
    (hρ : ∀ n, DiscreteTopology (RepSpace.toHom (ρ n)).range ∧
      ¬ IsElementary (RepSpace.toHom (ρ n)).range)
    (h : Tendsto ρ atTop (𝓝 ρ₀)) :
    DiscreteTopology (RepSpace.toHom ρ₀).range ∧ ¬ IsElementary (RepSpace.toHom ρ₀).range := by
  sorry

/-- 2.4 (Thurston, Proposition 9.1.5 and Corollary 9.1.8; Jørgensen–Marden): a geometric limit of
the images of discrete faithful representations converging algebraically is discrete and contains
the image of the algebraic limit. -/
theorem discrete_and_range_le_of_tendsto [Group.FG G] (hG : ¬ IsVirtuallyAbelian G)
    {ρ : ℕ → RepSpace G} {ρ₀ : RepSpace G} (hρ : ∀ n, ρ n ∈ discreteFaithful G)
    (h : Tendsto ρ atTop (𝓝 ρ₀))
    {H : ℕ → ClosedSubgroups PSL(2, ℂ)} (hH : ∀ n, (H n).1 = (RepSpace.toHom (ρ n)).range)
    {L : ClosedSubgroups PSL(2, ℂ)} (hL : Tendsto H atTop (𝓝 L)) :
    DiscreteTopology L.1 ∧ (RepSpace.toHom ρ₀).range ≤ L.1 := by
  sorry

/-- 2.3: `AH(G)` is Hausdorff for `G` finitely generated and not virtually abelian. -/
theorem t2Space_AH [Group.FG G] (hG : ¬ IsVirtuallyAbelian G) :
    T2Space (AH G) := by
  sorry

end Representations

/-! ## Layer 3: geometric convergence of quotients -/

section Quotients

/-- The base point `o = (0, 1)` of `ℍ³`. -/
def basePoint : ℍ³ := ofUpperHalfPlane UpperHalfPlane.I

/-- 3.1: the quotient distance `min_{γ ∈ Γ} d(x, γ y)`. -/
def orbitDist (Γ : Subgroup PSL(2, ℂ)) (x y : ℍ³) : ℝ :=
  ⨅ γ : Γ, dist x ((γ : PSL(2, ℂ)) • y)

/-- 3.1: the quotient `ℍ³/Γ` of a closed subgroup, a type synonym for the orbit space. -/
def KleinianQuotient (Γ : ClosedSubgroups PSL(2, ℂ)) : Type :=
  orbitRel.Quotient Γ.1 ℍ³

/-- 3.1: the quotient map. -/
def KleinianQuotient.mk (Γ : ClosedSubgroups PSL(2, ℂ)) (x : ℍ³) :
    KleinianQuotient Γ :=
  Quotient.mk _ x

/-- 3.1: the quotient metric on `ℍ³/Γ`; the axioms use that `Γ` is closed and acts properly. -/
instance (Γ : ClosedSubgroups PSL(2, ℂ)) :
    MetricSpace (KleinianQuotient Γ) where
  dist := Quotient.lift₂ (orbitDist Γ.1) (by sorry)
  dist_self := by sorry
  dist_comm := by sorry
  dist_triangle := by sorry
  eq_of_dist_eq_zero := by sorry

/-- 3.2: Chabauty convergence of closed subgroups gives pointed Gromov–Hausdorff convergence of the
quotients, pointed at the image of `o`. -/
theorem pointedGHConverges_of_tendsto
    {Γs : ℕ → ClosedSubgroups PSL(2, ℂ)} {Γ : ClosedSubgroups PSL(2, ℂ)}
    (h : Tendsto Γs atTop (𝓝 Γ)) :
    PointedGHConverges atTop (fun n => KleinianQuotient (Γs n))
      (fun n => KleinianQuotient.mk (Γs n) basePoint) (KleinianQuotient Γ)
      (KleinianQuotient.mk Γ basePoint) := by
  sorry

/-- 3.4 (Thurston, Corollary 9.1.7): torsion-free groups moving `o` by at least `ε` form a compact
set of the Chabauty space, all of whose members are discrete. -/
theorem isCompact_setOf_displacement {ε : ℝ} (hε : 0 < ε) :
    IsCompact {Γ : ClosedSubgroups PSL(2, ℂ) |
      (∀ γ ∈ Γ.1, γ ≠ 1 → ε ≤ dist basePoint (γ • basePoint)) ∧
        ∀ γ ∈ Γ.1, IsOfFinOrder γ → γ = 1} := by
  sorry

/-- 3.5: covolume is lower semicontinuous for geometric convergence to a discrete group. -/
theorem covolume_le_liminf
    {Γs : ℕ → ClosedSubgroups PSL(2, ℂ)} (hΓs : ∀ n, DiscreteTopology (Γs n).1)
    {Γ : ClosedSubgroups PSL(2, ℂ)} (h : Tendsto Γs atTop (𝓝 Γ)) [DiscreteTopology Γ.1] :
    covolume Γ.1 ℍ³ volume ≤ liminf (fun n => covolume (Γs n).1 ℍ³ volume) atTop := by
  sorry

end Quotients

/-! ## Layer 5: the length spectrum -/

section LengthSpectrum

/-- Purely hyperbolic: loxodromic with real complex length, i.e. `tr² g ∈ (4, ∞)`. -/
def IsPurelyHyperbolic (g : PSL(2, ℂ)) : Prop :=
  (traceSq g).im = 0 ∧ 4 < (traceSq g).re

/-- 5.1: the conjugacy classes of `Γ` of loxodromic elements of translation length at most `L`. -/
def loxodromicClasses (Γ : Subgroup PSL(2, ℂ)) (L : ℝ) : Set (ConjClasses Γ) :=
  {c | ∃ g : Γ, ConjClasses.mk g = c ∧ 0 < translationLength g ∧ translationLength g ≤ L}

/-- 5.2: the number of conjugacy classes of purely hyperbolic elements of length at most `L`; for
torsion-free `Γ` the classes come in distinct pairs `[γ], [γ⁻¹]`, so this is twice the number of
unoriented closed geodesics with real complex length. -/
def realLengthCount (Γ : Subgroup PSL(2, ℂ)) (L : ℝ) : ℕ∞ :=
  Set.encard {c : ConjClasses Γ | ∃ g : Γ, ConjClasses.mk g = c ∧
    IsPurelyHyperbolic g ∧ translationLength g ≤ L}

/-- 5.2: `ℓ_n`, the `(n+1)`-st smallest length, with multiplicity, of an unoriented closed geodesic
with real complex length (indexing from `0`), and `∞` if there are at most `n` of them
(Calegari–Freedman–Walker, Definition 5.3). -/
def realLengthSpectrum (Γ : Subgroup PSL(2, ℂ)) (n : ℕ) : ℝ≥0∞ :=
  ⨅ (L : ℝ) (_ : (2 * (n + 1) : ℕ∞) ≤ realLengthCount Γ L), ENNReal.ofReal L

/-- 5.2: `σ` in Calegari–Freedman–Walker's order: lexicographic, with the shorter geodesic larger,
which is the lexicographic order on sequences in the order dual of `[0, ∞]`. -/
def sigma (Γ : Subgroup PSL(2, ℂ)) : Lex (ℕ → (ℝ≥0∞)ᵒᵈ) :=
  toLex fun n => OrderDual.toDual (realLengthSpectrum Γ n)

/-- 5.1: a Kleinian group of finite covolume has finitely many conjugacy classes of loxodromic
elements of translation length at most `L`, torsion allowed. -/
theorem finite_loxodromicClasses {Γ : Subgroup PSL(2, ℂ)}
    (hΓ : IsCofinite Γ) (L : ℝ) : (loxodromicClasses Γ L).Finite := by
  sorry

/-- 5.2: for a torsion-free cofinite group every `ℓ_n` that is finite is attained, so `σ` lists
real lengths with multiplicity; in particular the count is finite. -/
theorem realLengthCount_ne_top {Γ : Subgroup PSL(2, ℂ)}
    (hΓ : IsCofinite Γ) (htf : IsTorsionFreeKleinian Γ) (L : ℝ) :
    realLengthCount Γ L ≠ ⊤ := by
  sorry

/-- 5.2: `σ` is a conjugacy invariant. -/
theorem sigma_map_conj (Γ : Subgroup PSL(2, ℂ)) (g : PSL(2, ℂ)) :
    sigma (Γ.map (MulAut.conj g).toMonoidHom) = sigma Γ := by
  sorry

/-- 5.1: a purely hyperbolic element has translation length `2 arcosh (|tr| / 2)`. -/
theorem translationLength_of_isPurelyHyperbolic {g : PSL(2, ℂ)} (hg : IsPurelyHyperbolic g) :
    translationLength g = 2 * Real.arcosh (Real.sqrt (traceSq g).re / 2) := by
  sorry

end LengthSpectrum

/-! ## Layer 6: the Jørgensen–Thurston theory of volumes -/

section Volumes

/-- The parabolic fixed points of `Γ` in `Ĉ`. -/
def parabolicFixedPoints (Γ : Subgroup PSL(2, ℂ)) : Set Ĉ :=
  {z | ∃ γ ∈ Γ, ProjectiveSpecialLinearGroup.IsParabolic γ ∧ γ • z = z}

/-- The number of cusps: the number of `Γ`-orbits of parabolic fixed points. -/
def cuspCount (Γ : Subgroup PSL(2, ℂ)) : ℕ∞ :=
  Set.encard ((Quotient.mk (orbitRel Γ Ĉ)) '' parabolicFixedPoints Γ)

/-- 6.2 (Jørgensen; Thurston, Theorems 5.11.2 and 5.12.1), group form: torsion-free cofinite
Kleinian groups of bounded covolume, framed at points of injectivity radius at least `ε/2`, have a
Chabauty convergent subsequence whose limit is torsion-free cofinite Kleinian, with covolumes
converging to its covolume. -/
theorem exists_tendsto_covolume {ε : ℝ} (hε : 0 < ε) {V : ℝ≥0∞} {Γs : ℕ → ClosedSubgroups PSL(2, ℂ)}
    (htf : ∀ n, IsTorsionFreeKleinian (Γs n).1) (hcof : ∀ n, IsCofinite (Γs n).1)
    (hV : ∀ n, covolume (Γs n).1 ℍ³ volume ≤ V)
    (hthick : ∀ n, ∀ γ ∈ (Γs n).1, γ ≠ 1 → ε ≤ dist basePoint (γ • basePoint)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ Γ : ClosedSubgroups PSL(2, ℂ),
      Tendsto (Γs ∘ φ) atTop (𝓝 Γ) ∧ IsTorsionFreeKleinian Γ.1 ∧ IsCofinite Γ.1 ∧
      Tendsto (fun n => covolume (Γs (φ n)).1 ℍ³ volume) atTop (𝓝 (covolume Γ.1 ℍ³ volume)) := by
  sorry

/-- 6.3 item 3: the set of volumes is closed. -/
theorem isClosed_hyperbolicVolumes : IsClosed hyperbolicVolumes := by
  sorry

/-- 6.3 item 4 (Thurston, Corollary 6.6.1): the set of volumes is well ordered. -/
theorem wellFoundedOn_hyperbolicVolumes : hyperbolicVolumes.WellFoundedOn (· < ·) := by
  sorry

/-- 6.3 item 5 (Thurston, Corollary 6.6.2): finitely many conjugacy classes of torsion-free
cofinite Kleinian groups have a given covolume. -/
theorem finite_conjClasses_covolume_eq (v : ℝ) :
    ∃ s : Finset (Subgroup PSL(2, ℂ)), ∀ Γ : Subgroup PSL(2, ℂ),
      IsTorsionFreeKleinian Γ → IsCofinite Γ → (covolume Γ ℍ³ volume).toReal = v →
        ∃ Γ' ∈ s, ∃ g : PSL(2, ℂ), Γ = Γ'.map (MulAut.conj g).toMonoidHom := by
  sorry

/-- 6.3 item 6: the `k`-th derived set of the set of volumes is the set of volumes of manifolds with
at least `k` cusps. -/
theorem derivedSet_iterate_hyperbolicVolumes (k : ℕ) :
    derivedSet^[k] hyperbolicVolumes =
      {v | ∃ Γ : Subgroup PSL(2, ℂ), IsTorsionFreeKleinian Γ ∧ IsCofinite Γ ∧
        (covolume Γ ℍ³ volume).toReal = v ∧ (k : ℕ∞) ≤ cuspCount Γ} := by
  sorry

/-- 6.3 item 7 (Thurston, §6.6): the set of volumes has order type `ω^ω`. -/
theorem hyperbolicVolumes_orderIso :
    Nonempty (hyperbolicVolumes ≃o Set.Iio (Ordinal.omega0.{0} ^ Ordinal.omega0.{0})) := by
  sorry

end Volumes

end

end TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds
