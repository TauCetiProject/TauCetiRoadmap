import Mathlib
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Covolume
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.Distance
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.ProperAction
import TauCeti.Topology.MetricSpace.Orbit.Quotient
import TauCeti.Topology.Compactification.OnePoint.ProjectiveLine
import TauCeti.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup.FinTwo

/-!
# Geometric convergence of hyperbolic manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need, each with a real body. Hyperbolic space `ℍ³` is Tau Ceti's
`TauCeti.UpperHalfSpace ℂ` with its metric, volume and Möbius action of `PSL(2, ℂ)`; Kleinian
groups are Tau Ceti's `Subgroup.IsTorsionFreeKleinian` and `Subgroup.IsCofiniteKleinian`, with the
covolume `MeasureTheory.covolume`; closed subgroups are Mathlib's `ClosedSubgroup`; the action on
`Ĉ = OnePoint ℂ` and parabolic elements are Tau Ceti's.

Some definitions are copied from the roadmaps that own them, each in a section marked with its
owner: the Fell topology (RandomClosedSetsAndBooleanModels §1.1) and the Chabauty topology on closed
subgroups (LatticesInLieGroups §2.2); pointed Gromov–Hausdorff convergence
(LengthSpacesAndPointedLimitsDictionary §1.1); the trace, translation length, limit set and
elementary groups (GeometricallyFiniteKleinianGroups §§1.3, 1.4, 2.1 and 2.3); and the set of
volumes (KleinianGroups §5.1).

Headline theorems of the README that are not stated here, and what each lacks at the pins:

- the convergence of Dehn fillings and their volumes (Layer 4): Tau Ceti has slopes and Dehn
  fillings (`TauCeti.Slope`, `TauCeti.DehnFilling`), but not the holonomy group of the hyperbolic
  structure on a filling, nor orbifold fillings with cone angle `2π/n`;
- bi-Lipschitz convergence of balls (§3.3): a smooth structure on the regular part of the quotient
  `ℍ³/Γ`, in which the comparison embeddings live;
- manifolds with totally geodesic boundary, their doubles and orthogeodesics (§5.3): hyperbolic
  manifolds with boundary;
- convergence of length spectra (§5.4): closed geodesics of the quotient, carried by the
  comparison embeddings of §3.3;
- the topological form of Jørgensen's compactness theorem (§6.2): thick parts of the quotients as
  submanifolds, and Dehn fillings of the limit as above. Its group form is stated.
-/

namespace TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

open MeasureTheory Matrix MulAction Filter Topology Set Metric TauCeti
open TopologicalSpace (Closeds)
open scoped MatrixGroups ENNReal NNReal Pointwise

noncomputable section

universe u v

/-- The Riemann sphere `Ĉ = ℂ ∪ {∞}`. -/
scoped notation "Ĉ" => OnePoint ℂ

/-- Hyperbolic `3`-space, Tau Ceti's upper half-space model over `ℂ`. -/
scoped notation "ℍ³" => TauCeti.UpperHalfSpace ℂ

/-! ## Copied from LengthSpacesAndPointedLimitsDictionary, its §1.1

LengthSpacesAndPointedLimitsDictionary owns these two definitions; they are copied verbatim from
its `Suggested.lean`. -/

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

/-! ## Copied from GeometricallyFiniteKleinianGroups, its §§1.3, 1.4, 2.1 and 2.3

GeometricallyFiniteKleinianGroups owns these declarations; they are copied verbatim from its
`Suggested.lean`, over the same Tau Ceti carriers. -/

section GeometricallyFinite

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

/-- 1.4 The translation length of `g`: `inf_{p ∈ ℍ³} d(p, g p)`. -/
def translationLength (g : PSL(2, ℂ)) : ℝ :=
  ⨅ p : ℍ³, dist p (g • p)

variable (Γ : Subgroup PSL(2, ℂ))

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: the points of `Ĉ` that are accumulation points of some orbit
of `Γ` in `Ĉ`. This is CoarseGeometryOfGroupsDictionary §5.1's limit set, for the restricted
action of `Γ` on `Ĉ`. -/
def limitSet : Set Ĉ := {x | ∃ y : Ĉ, AccPt x (𝓟 (MulAction.orbit Γ y))}

/-- 2.3 A subgroup is *elementary* if its limit set has at most two points. -/
def IsElementary : Prop := (limitSet Γ).encard ≤ 2

end GeometricallyFinite

/-! ## Copied from RandomClosedSetsAndBooleanModels, its §1.1, and LatticesInLieGroups, its §2.2

RandomClosedSetsAndBooleanModels owns the Fell topology and LatticesInLieGroups the Chabauty
topology on closed subgroups. The first is copied verbatim; the second is copied with its Fell
topology written as `fellTopology`. Mathlib gives `Closeds X` of a metric space the topology of the
Hausdorff distance, so the Fell topology is passed explicitly; Mathlib's `ClosedSubgroup G` has no
topology, and the Chabauty topology is made a local instance on it below. -/

section Chabauty

/-- RandomClosedSetsAndBooleanModels §1.1: the **Fell topology** (hit-and-miss topology) on the
closed sets, generated by the sets of closed sets missing a compact set and by the sets of closed
sets hitting an open set. -/
@[instance_reducible]
def fellTopology {E : Type*} [TopologicalSpace E] : TopologicalSpace (Closeds E) :=
  TopologicalSpace.generateFrom
    ({A | ∃ C : Set E, IsCompact C ∧ A = {F : Closeds E | (F : Set E) ∩ C = ∅}} ∪
      {A | ∃ U : Set E, IsOpen U ∧ A = {F : Closeds E | ((F : Set E) ∩ U).Nonempty}})

/-- LatticesInLieGroups §2.2: the **Chabauty topology** on the closed subgroups of a topological
group, induced from the Fell topology on closed subsets. -/
@[reducible]
def chabauty (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] :
    TopologicalSpace (ClosedSubgroup G) :=
  TopologicalSpace.induced (fun H : ClosedSubgroup G => (⟨H, H.isClosed'⟩ : Closeds G))
    fellTopology

end Chabauty

attribute [local instance] chabauty

/-! ## Layer 1: limits of discrete subgroups -/

section ClosedSubgroups

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- 1.2 (Thurston, Proposition 9.1.5): if representations converge pointwise and the closures of
their images converge, the image of the limit lies in the limit. -/
theorem range_le_of_tendsto [LocallyCompactSpace G] [T2Space G]
    {Γ' : Type*} [Group Γ'] {ρ : ℕ → Γ' →* G} {ρ₀ : Γ' →* G}
    (hρ : ∀ g, Tendsto (fun n => ρ n g) atTop (𝓝 (ρ₀ g)))
    {H : ℕ → ClosedSubgroup G} (hH : ∀ n, (H n : Subgroup G) = (ρ n).range.topologicalClosure)
    {L : ClosedSubgroup G} (hL : Tendsto H atTop (𝓝 L)) :
    ρ₀.range ≤ (L : Subgroup G) := by
  sorry

end ClosedSubgroups

section LimitsOfDiscrete

/-- 1.3 item 2: a Chabauty limit of Kleinian groups with no invariant pair (a nonempty subset of
`Ĉ` with at most two points that it preserves) is discrete. -/
theorem discreteTopology_of_tendsto
    {Γs : ℕ → ClosedSubgroup PSL(2, ℂ)}
    (hΓs : ∀ n, DiscreteTopology (Γs n : Subgroup PSL(2, ℂ)))
    {Γ : ClosedSubgroup PSL(2, ℂ)} (h : Tendsto Γs atTop (𝓝 Γ))
    (hΓ : ¬ ∃ F : Set Ĉ, F.Nonempty ∧ F.encard ≤ 2 ∧ ∀ γ ∈ Γ, ∀ z ∈ F, γ • z ∈ F) :
    DiscreteTopology (Γ : Subgroup PSL(2, ℂ)) := by
  sorry

/-- 1.3 item 4: a discrete Chabauty limit of torsion-free groups is torsion free. -/
theorem torsionFree_of_tendsto
    {Γs : ℕ → ClosedSubgroup PSL(2, ℂ)}
    (htf : ∀ n, ∀ g ∈ Γs n, IsOfFinOrder g → g = 1)
    {Γ : ClosedSubgroup PSL(2, ℂ)} (h : Tendsto Γs atTop (𝓝 Γ))
    [DiscreteTopology (Γ : Subgroup PSL(2, ℂ))] :
    ∀ g ∈ Γ, IsOfFinOrder g → g = 1 := by
  sorry

end LimitsOfDiscrete

/-! ## Layer 2: representations and algebraic convergence -/

section Representations

variable (G : Type*) [Group G]

/-- 2.1: `Hom(G, PSL(2, ℂ))`, with the topology of pointwise convergence of
GeometricallyFiniteKleinianGroups' Conventions and §9.3. -/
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
    {H : ℕ → ClosedSubgroup PSL(2, ℂ)}
    (hH : ∀ n, (H n : Subgroup PSL(2, ℂ)) = (RepSpace.toHom (ρ n)).range)
    {L : ClosedSubgroup PSL(2, ℂ)} (hL : Tendsto H atTop (𝓝 L)) :
    DiscreteTopology (L : Subgroup PSL(2, ℂ)) ∧
      (RepSpace.toHom ρ₀).range ≤ (L : Subgroup PSL(2, ℂ)) := by
  sorry

/-- 2.3: `AH(G)` is Hausdorff for `G` finitely generated and not virtually abelian. -/
theorem t2Space_AH [Group.FG G] (hG : ¬ IsVirtuallyAbelian G) :
    T2Space (AH G) := by
  sorry

end Representations

/-! ## Layer 3: geometric convergence of quotients -/

section Quotients

/-- The Möbius action of a subgroup of `PSL(2, ℂ)` on `ℍ³` is isometric, as that of `PSL(2, ℂ)`
is. -/
instance (Γ : Subgroup PSL(2, ℂ)) : IsIsometricSMul Γ ℍ³ :=
  ⟨fun g => isometry_smul ℍ³ (g : PSL(2, ℂ))⟩

/-- 3.1: the quotient `ℍ³/Γ` of a closed subgroup, a type synonym for the orbit space. -/
def KleinianQuotient (Γ : ClosedSubgroup PSL(2, ℂ)) : Type :=
  orbitRel.Quotient (Γ : Subgroup PSL(2, ℂ)) ℍ³

/-- 3.1: the quotient map. -/
def KleinianQuotient.mk (Γ : ClosedSubgroup PSL(2, ℂ)) (x : ℍ³) :
    KleinianQuotient Γ :=
  Quotient.mk _ x

/-- 3.1: the orbits of a closed subgroup of `PSL(2, ℂ)` in `ℍ³` are closed, because the action of
`PSL(2, ℂ)` on `ℍ³` is proper. -/
theorem isClosed_orbit (Γ : ClosedSubgroup PSL(2, ℂ)) (y : ℍ³) :
    IsClosed (MulAction.orbit (Γ : Subgroup PSL(2, ℂ)) y) := by
  have h : MulAction.orbit (Γ : Subgroup PSL(2, ℂ)) y =
      (Γ : Set PSL(2, ℂ)) • ({y} : Set ℍ³) := by
    rw [Set.smul_singleton]
    ext z
    exact ⟨fun ⟨g, hg⟩ => ⟨g, g.2, hg⟩, fun ⟨g, hg, e⟩ => ⟨⟨g, hg⟩, e⟩⟩
  rw [h]
  exact IsClosed.smul_right_of_isCompact Γ.isClosed' isCompact_singleton

/-- 3.1: the quotient metric `d([x], [y]) = inf_{γ ∈ Γ} d(x, γ y)` on `ℍ³/Γ`, Tau Ceti's
orbit-space pseudometric of an isometric action, which is definite because the orbits are
closed (`isClosed_orbit`). -/
instance (Γ : ClosedSubgroup PSL(2, ℂ)) : MetricSpace (KleinianQuotient Γ) where
  toPseudoMetricSpace := orbitRel.Quotient.instPseudoMetricSpace
  eq_of_dist_eq_zero {p q} h := by
    induction p using Quotient.inductionOn with | h x => ?_
    induction q using Quotient.inductionOn with | h y => ?_
    exact (orbitRel.Quotient.dist_mk_mk_eq_zero_iff (isClosed_orbit Γ y)).1 h

/-- 3.2: Chabauty convergence of closed subgroups gives pointed Gromov–Hausdorff convergence of the
quotients, pointed at the image of the base point `o = (0, 1)`. -/
theorem pointedGHConverges_of_tendsto
    {Γs : ℕ → ClosedSubgroup PSL(2, ℂ)} {Γ : ClosedSubgroup PSL(2, ℂ)}
    (h : Tendsto Γs atTop (𝓝 Γ)) :
    PointedGHConverges atTop (fun n => KleinianQuotient (Γs n))
      (fun n => KleinianQuotient.mk (Γs n) UpperHalfSpace.basePoint) (KleinianQuotient Γ)
      (KleinianQuotient.mk Γ UpperHalfSpace.basePoint) := by
  sorry

/-- 3.4 (Thurston, Corollary 9.1.7): torsion-free groups moving `o` by at least `ε` form a compact
set of the Chabauty space, all of whose members are discrete. -/
theorem isCompact_setOf_displacement {ε : ℝ} (hε : 0 < ε) :
    IsCompact {Γ : ClosedSubgroup PSL(2, ℂ) |
      (∀ γ ∈ Γ, γ ≠ 1 →
        ε ≤ dist (UpperHalfSpace.basePoint : ℍ³) (γ • UpperHalfSpace.basePoint)) ∧
        ∀ γ ∈ Γ, IsOfFinOrder γ → γ = 1} := by
  sorry

/-- 3.5: covolume is lower semicontinuous for geometric convergence to a discrete group. -/
theorem covolume_le_liminf
    {Γs : ℕ → ClosedSubgroup PSL(2, ℂ)}
    (hΓs : ∀ n, DiscreteTopology (Γs n : Subgroup PSL(2, ℂ)))
    {Γ : ClosedSubgroup PSL(2, ℂ)} (h : Tendsto Γs atTop (𝓝 Γ))
    [DiscreteTopology (Γ : Subgroup PSL(2, ℂ))] :
    covolume (Γ : Subgroup PSL(2, ℂ)) ℍ³ ≤
      liminf (fun n => covolume (Γs n : Subgroup PSL(2, ℂ)) ℍ³) atTop := by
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
    (hΓ : Γ.IsCofiniteKleinian) (L : ℝ) : (loxodromicClasses Γ L).Finite := by
  sorry

/-- 5.2: a Kleinian group of finite covolume has finitely many conjugacy classes of purely
hyperbolic elements of length at most `L`. -/
theorem realLengthCount_ne_top {Γ : Subgroup PSL(2, ℂ)}
    (hΓ : Γ.IsCofiniteKleinian) (L : ℝ) :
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

/-! ## Copied from KleinianGroups, its §5.1

KleinianGroups owns the set of volumes; its definition is copied here, over Tau Ceti's
torsion-free and cofinite Kleinian groups. -/

section KleinianGroups

/-- 5.1: the volumes of orientable finite-volume hyperbolic `3`-manifolds: `v` is one when some
torsion-free cofinite Kleinian subgroup of `PSL(2, ℂ)` has real covolume `v`. -/
def hyperbolicVolumes : Set ℝ :=
  {v | ∃ Γ : Subgroup PSL(2, ℂ),
    Γ.IsTorsionFreeKleinian ∧ Γ.IsCofiniteKleinian ∧ (covolume Γ ℍ³).toReal = v}

end KleinianGroups

/-! ## Layer 6: the Jørgensen–Thurston theory of volumes -/

section Volumes

/-- The parabolic fixed points of `Γ` in `Ĉ`. -/
def parabolicFixedPoints (Γ : Subgroup PSL(2, ℂ)) : Set Ĉ :=
  {z | ∃ γ ∈ Γ, ProjectiveSpecialLinearGroup.IsParabolic γ ∧ γ • z = z}

/-- The number of cusps: the number of `Γ`-orbits of parabolic fixed points. -/
def cuspCount (Γ : Subgroup PSL(2, ℂ)) : ℕ∞ :=
  Set.encard ((Quotient.mk (orbitRel Γ Ĉ)) '' parabolicFixedPoints Γ)

/-- 6.2 (Jørgensen; Thurston, Theorems 5.11.2 and 5.12.1), group form: torsion-free cofinite
Kleinian groups of covolume at most a real number `V`, framed at points of injectivity radius at
least `ε/2`, have a Chabauty convergent subsequence whose limit is torsion-free cofinite Kleinian,
with covolumes converging to its covolume. -/
theorem exists_tendsto_covolume {ε : ℝ} (hε : 0 < ε) {V : ℝ≥0}
    {Γs : ℕ → ClosedSubgroup PSL(2, ℂ)}
    (htf : ∀ n, (Γs n : Subgroup PSL(2, ℂ)).IsTorsionFreeKleinian)
    (hcof : ∀ n, (Γs n : Subgroup PSL(2, ℂ)).IsCofiniteKleinian)
    (hV : ∀ n, covolume (Γs n : Subgroup PSL(2, ℂ)) ℍ³ ≤ V)
    (hthick : ∀ n, ∀ γ ∈ Γs n, γ ≠ 1 →
      ε ≤ dist (UpperHalfSpace.basePoint : ℍ³) (γ • UpperHalfSpace.basePoint)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ Γ : ClosedSubgroup PSL(2, ℂ),
      Tendsto (Γs ∘ φ) atTop (𝓝 Γ) ∧ (Γ : Subgroup PSL(2, ℂ)).IsTorsionFreeKleinian ∧
      (Γ : Subgroup PSL(2, ℂ)).IsCofiniteKleinian ∧
      Tendsto (fun n => covolume (Γs (φ n) : Subgroup PSL(2, ℂ)) ℍ³) atTop
        (𝓝 (covolume (Γ : Subgroup PSL(2, ℂ)) ℍ³)) := by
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
      Γ.IsTorsionFreeKleinian → Γ.IsCofiniteKleinian → (covolume Γ ℍ³).toReal = v →
        ∃ Γ' ∈ s, ∃ g : PSL(2, ℂ), Γ = Γ'.map (MulAut.conj g).toMonoidHom := by
  sorry

/-- 6.3 item 6: the `k`-th derived set of the set of volumes is the set of volumes of manifolds with
at least `k` cusps. -/
theorem derivedSet_iterate_hyperbolicVolumes (k : ℕ) :
    derivedSet^[k] hyperbolicVolumes =
      {v | ∃ Γ : Subgroup PSL(2, ℂ), Γ.IsTorsionFreeKleinian ∧ Γ.IsCofiniteKleinian ∧
        (covolume Γ ℍ³).toReal = v ∧ (k : ℕ∞) ≤ cuspCount Γ} := by
  sorry

/-- 6.3 item 7 (Thurston, §6.6): the set of volumes has order type `ω^ω`. -/
theorem nonempty_orderIso_hyperbolicVolumes :
    Nonempty (hyperbolicVolumes ≃o Set.Iio (Ordinal.omega0.{0} ^ Ordinal.omega0.{0})) := by
  sorry

end Volumes

end

end TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds
