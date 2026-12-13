module

import Mathlib
import TauCeti.Geometry.Toric.Algebraic.Fan.StarSubdivision

/-!
# Weak factorization of regular fans and regular cone complexes: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions their statements need; the README carries every other target, its API and its
checks.

Fans are Tau Ceti's `TauCeti.Toric.Fan` for a lattice `i : N →+ V`. One dimension higher they
are fans for `liftLattice i : N × ℤ →+ V × ℝ`, the vertical vector is `v₀ = (0, 1)`, and the
projection `π` is the first projection `LinearMap.fst ℝ V ℝ`. A cobordism, written Σ in the
README, is written `Θ` here, since `Σ` is reserved notation in Lean.

The headline theorems of the README's summary on fans, all stated below:

* `reflTransGen_isElementaryStep_iff_exists_cobordism` (README 3.7): two regular fans are joined
  by a chain exactly when they bound a simplicial, collapsible, π-nonsingular cobordism.
* `exists_piNonsingular_starSubdivisions` (README 4.5): π-desingularization.
* `exists_chain_of_isProjectiveSubdivision` (README 6.1): relative factorization.
* `exists_chain_of_support_eq` (README 6.2): weak factorization of regular fans with the
  projectivity index.

Also stated below are the two deep results of Layer 1, through which the README obtains
collapsible cobordisms from projectivity (README 3.6):

* `exists_regularStarSubdivisions_forall_le` (README 1.3): domination of a regular fan, by
  regular star subdivisions along two-dimensional cones, below any fan whose support contains
  its support.
* `exists_regularStarSubdivisions_isAbsolutelyProjective` (README 1.4): the toric Moishezon
  theorem.

Not statable at the pins: the factorization of regular generalized cone complexes (README 7.2),
its form for two regular cone complexes with a common subdivision (README 7.3), and its
functoriality and equivariance (README 7.4). They need generalized cone complexes, cone
complexes, their subdivisions, functions and face maps, which Mathlib and Tau Ceti do not have
at the pins; these carriers belong to ConeComplexesAndSubdivisions (§§1.1, 2.1, 6.1–6.2) and
are not restated here.
-/

namespace TauCetiRoadmap.ToricWeakFactorization

open TauCeti.Toric Filter Topology

noncomputable section

/-! ## Layer 0: Chains of regular fans and projective subdivisions -/

/-- `Φ'` is the regular star subdivision of the regular fan `Φ` along its cone `σ`, the fan
`TauCeti.Toric.Fan.starSubdivisionAlong` (README 0.1). -/
def IsRegularStarSubdivision {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (Φ' Φ : Fan i) (σ : PointedCone ℝ V) : Prop :=
  ∃ (hΦ : Φ.IsRegular) (hσ : σ ∈ Φ.cones), Φ' = Φ.starSubdivisionAlong hΦ hσ

/-- Two fans are related by an *elementary step* (README 0.1; Abramovich–Matsuki–Rashid,
Definition 2.1) when one is the regular star subdivision of the other along one of its cones of
dimension at least two. Both fans are then regular. -/
def IsElementaryStep {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (Φ Φ' : Fan i) : Prop :=
  ∃ σ : PointedCone ℝ V, 2 ≤ Module.finrank ℝ (Submodule.span ℝ (σ : Set V)) ∧
    (IsRegularStarSubdivision Φ' Φ σ ∨ IsRegularStarSubdivision Φ Φ' σ)

/-- `Φ'` is a *projective subdivision* of `Φ` (README, Conventions; the fan form of
ConeComplexesAndSubdivisions §4.2 for the complex of `Φ`): `Φ'` subdivides `Φ`, and some
function, agreeing on every cone of `Φ'` with a linear form rational on the lattice, is convex
on every cone of `Φ` and additive on two points of a cone of `Φ` only when they lie in a common
cone of `Φ'`. -/
def IsProjectiveSubdivision {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (Φ' Φ : Fan i) : Prop :=
  Φ'.IsSubdivision Φ ∧ ∃ ψ : V → ℝ,
    (∀ C ∈ Φ'.cones, ∃ m : Module.Dual ℝ V,
      (∀ n : N, ∃ q : ℚ, m (i n) = (q : ℝ)) ∧ ∀ x ∈ C, ψ x = m x) ∧
    (∀ σ ∈ Φ.cones, ConvexOn ℝ (σ : Set V) ψ) ∧
    ∀ σ ∈ Φ.cones, ∀ x ∈ σ, ∀ y ∈ σ, ψ (x + y) = ψ x + ψ y →
      ∃ C ∈ Φ'.cones, x ∈ C ∧ y ∈ C

/-- A fan is *absolutely projective* (README, Conventions; the fan of a projective toric
variety) when it is complete and some function, agreeing on every cone with a linear form
rational on the lattice, is convex on all of `V` and additive on two points only when they lie
in a common cone. -/
def IsAbsolutelyProjective {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (Φ : Fan i) : Prop :=
  Φ.IsComplete ∧ ∃ ψ : V → ℝ,
    (∀ C ∈ Φ.cones, ∃ m : Module.Dual ℝ V,
      (∀ n : N, ∃ q : ℚ, m (i n) = (q : ℝ)) ∧ ∀ x ∈ C, ψ x = m x) ∧
    ConvexOn ℝ Set.univ ψ ∧
    ∀ x y : V, ψ (x + y) = ψ x + ψ y → ∃ C ∈ Φ.cones, x ∈ C ∧ y ∈ C

/-! ## Layer 1: Completion and domination -/

/-- **Domination** (README 1.3; the De Concini–Procesi lemma in its fan form, Bonavero,
Théorème 3.4, for complete regular fans). If `Φ` is a regular fan and `Ψ` a fan whose support
contains that of `Φ`, finitely many regular star subdivisions along two-dimensional cones,
starting from `Φ`, give a fan each of whose cones lies in a cone of `Ψ`. -/
theorem exists_regularStarSubdivisions_forall_le {N V : Type*} [AddCommGroup N]
    [AddCommGroup V] [Module ℝ V] {i : N →+ V} {Φ Ψ : Fan i} (hΦ : Φ.IsRegular)
    (hΦΨ : Φ.support ⊆ Ψ.support) :
    ∃ (l : ℕ) (F : Fin (l + 1) → Fan i), F 0 = Φ ∧
      (∀ j : Fin l, ∃ σ : PointedCone ℝ V,
        Module.finrank ℝ (Submodule.span ℝ (σ : Set V)) = 2 ∧
          IsRegularStarSubdivision (F j.succ) (F j.castSucc) σ) ∧
      ∀ C ∈ (F (Fin.last l)).cones, ∃ D ∈ Ψ.cones, C ≤ D := by
  sorry

/-- **The toric Moishezon theorem** (README 1.4; Bonavero, Théorème 3.5). Every complete
regular fan becomes absolutely projective after finitely many regular star subdivisions along
two-dimensional cones. -/
theorem exists_regularStarSubdivisions_isAbsolutelyProjective {N V : Type*} [AddCommGroup N]
    [AddCommGroup V] [Module ℝ V] {i : N →+ V} {Φ : Fan i} (hΦ : Φ.IsRegular)
    (hc : Φ.IsComplete) :
    ∃ (l : ℕ) (F : Fin (l + 1) → Fan i), F 0 = Φ ∧
      (∀ j : Fin l, ∃ σ : PointedCone ℝ V,
        Module.finrank ℝ (Submodule.span ℝ (σ : Set V)) = 2 ∧
          IsRegularStarSubdivision (F j.succ) (F j.castSucc) σ) ∧
      IsAbsolutelyProjective (F (Fin.last l)) := by
  sorry

/-! ## Layer 2: Cobordisms of fans -/

/-- The lattice `N × ℤ` in `V × ℝ`, the componentwise map (README, Conventions, one dimension
higher). -/
def liftLattice {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V] (i : N →+ V) :
    N × ℤ →+ V × ℝ :=
  i.prodMap (Int.castAddHom ℝ)

/-- A cone of `V × ℝ` is *π-strictly convex* (README 2.1; Abramovich–Matsuki–Rashid, (2.2.1))
when two of its points with opposite projections are both zero. -/
def IsPiStrictlyConvex {V : Type*} [AddCommGroup V] [Module ℝ V]
    (τ : PointedCone ℝ (V × ℝ)) : Prop :=
  ∀ x ∈ τ, ∀ y ∈ τ, x.1 = -y.1 → x = 0 ∧ y = 0

/-- A cone of `V × ℝ` is *π-independent* (README 2.1; Abramovich–Matsuki–Rashid, Definition 3.1)
when the vertical vector `v₀ = (0, 1)` is not in its real span, that is, when the projection is
injective on its span; otherwise it is π-dependent. -/
def IsPiIndependent {V : Type*} [AddCommGroup V] [Module ℝ V]
    (τ : PointedCone ℝ (V × ℝ)) : Prop :=
  ((0 : V), (1 : ℝ)) ∉ Submodule.span ℝ (τ : Set (V × ℝ))

/-- A *circuit* (README 2.1; Abramovich–Matsuki–Rashid, Definition 3.1): a π-dependent cone all
of whose proper faces are π-independent. -/
def IsCircuit {V : Type*} [AddCommGroup V] [Module ℝ V] (δ : PointedCone ℝ (V × ℝ)) : Prop :=
  ¬IsPiIndependent δ ∧
    ∀ F : PointedCone ℝ (V × ℝ), F.IsFaceOf δ → F ≠ δ → IsPiIndependent F

/-- The support of a set of cones: the union of the cones. For the cones of a fan it is
`TauCeti.Toric.Fan.support`. -/
def supportOf {W : Type*} [AddCommGroup W] [Module ℝ W] (S : Set (PointedCone ℝ W)) : Set W :=
  ⋃ τ ∈ S, (τ : Set W)

/-- The *lower boundary* of a set of cones of `V × ℝ` (README 2.2; Abramovich–Matsuki–Rashid,
Definition 2.2): the cones `τ` of the set such that for every point `p` of `τ`, `p − ε v₀` lies
outside the support for all sufficiently small `ε > 0`. -/
def lowerBoundary {V : Type*} [AddCommGroup V] [Module ℝ V]
    (S : Set (PointedCone ℝ (V × ℝ))) : Set (PointedCone ℝ (V × ℝ)) :=
  {τ | τ ∈ S ∧ ∀ p ∈ τ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), p - ε • ((0 : V), (1 : ℝ)) ∉ supportOf S}

/-- The *upper boundary* of a set of cones of `V × ℝ` (README 2.2): as `lowerBoundary`, with
`p + ε v₀`. -/
def upperBoundary {V : Type*} [AddCommGroup V] [Module ℝ V]
    (S : Set (PointedCone ℝ (V × ℝ))) : Set (PointedCone ℝ (V × ℝ)) :=
  {τ | τ ∈ S ∧ ∀ p ∈ τ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), p + ε • ((0 : V), (1 : ℝ)) ∉ supportOf S}

/-- `Θ` is a *cobordism* between the fans `Δm` (below) and `Δp` (above) (README 2.2;
Abramovich–Matsuki–Rashid, Definition 2.2, conditions (2.2.1)–(2.2.3)): its cones are
π-strictly convex; the projection maps the cones of its lower boundary bijectively onto the
cones of `Δm`, each injectively on its span, and likewise the upper boundary onto `Δp`; and its
support consists of the points over the support of `Δm` lying between a point of the lower and a
point of the upper boundary. -/
structure IsCobordism {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (Θ : Fan (liftLattice i)) (Δm Δp : Fan i) : Prop where
  /-- Every cone is π-strictly convex. -/
  isPiStrictlyConvex : ∀ τ ∈ Θ.cones, IsPiStrictlyConvex τ
  /-- The cones of the lower boundary are π-independent. -/
  isPiIndependent_lower : ∀ τ ∈ lowerBoundary Θ.cones, IsPiIndependent τ
  /-- The projection is a bijection from the lower boundary onto the cones of `Δm`. -/
  bijOn_lower : Set.BijOn (fun τ : PointedCone ℝ (V × ℝ) ↦ τ.map (LinearMap.fst ℝ V ℝ))
    (lowerBoundary Θ.cones) Δm.cones
  /-- The cones of the upper boundary are π-independent. -/
  isPiIndependent_upper : ∀ τ ∈ upperBoundary Θ.cones, IsPiIndependent τ
  /-- The projection is a bijection from the upper boundary onto the cones of `Δp`. -/
  bijOn_upper : Set.BijOn (fun τ : PointedCone ℝ (V × ℝ) ↦ τ.map (LinearMap.fst ℝ V ℝ))
    (upperBoundary Θ.cones) Δp.cones
  /-- The support lies between the two boundaries. -/
  mem_support_iff : ∀ p : V × ℝ, p ∈ Θ.support ↔ p.1 ∈ Δm.support ∧
    ∃ a b : ℝ, (p.1, a) ∈ supportOf (lowerBoundary Θ.cones) ∧
      (p.1, b) ∈ supportOf (upperBoundary Θ.cones) ∧ a ≤ p.2 ∧ p.2 ≤ b

/-- A fan of `V × ℝ` is *π-nonsingular* (README 2.1; Abramovich–Matsuki–Rashid, Definition 3.1)
when the projection of each of its π-independent cones is a regular cone of the lattice `i`. -/
def IsPiNonsingular {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (Θ : Fan (liftLattice i)) : Prop :=
  ∀ τ ∈ Θ.cones, IsPiIndependent τ → IsRegularCone i (τ.map (LinearMap.fst ℝ V ℝ))

/-! ## Layer 3: Collapsibility -/

/-- The closed star of a cone `δ` in a set of cones: the cones of the set lying in a cone of the
set that contains `δ` (ConeComplexesAndSubdivisions §1.1, for the complex of a fan). -/
def closedStar {W : Type*} [AddCommGroup W] [Module ℝ W] (S : Set (PointedCone ℝ W))
    (δ : PointedCone ℝ W) : Set (PointedCone ℝ W) :=
  {γ | γ ∈ S ∧ ∃ ζ ∈ S, δ ≤ ζ ∧ γ ≤ ζ}

/-- An edge `δ → δ'` of the *circuit graph* of `Θ` (README 3.1; Abramovich–Matsuki–Rashid,
Definition 4.2): `δ` and `δ'` are circuits of `Θ`, and some point `p` of the upper boundary of
the closed star of `δ` and of the lower boundary of the closed star of `δ'` has `p − ε v₀` in the
first closed star and `p + ε v₀` in the second for all sufficiently small `ε > 0`. -/
def CircuitEdge {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V] {i : N →+ V}
    (Θ : Fan (liftLattice i)) (δ δ' : PointedCone ℝ (V × ℝ)) : Prop :=
  δ ∈ Θ.cones ∧ IsCircuit δ ∧ δ' ∈ Θ.cones ∧ IsCircuit δ' ∧
    ∃ p : V × ℝ, p ∈ supportOf (upperBoundary (closedStar Θ.cones δ)) ∧
      p ∈ supportOf (lowerBoundary (closedStar Θ.cones δ')) ∧
      ∀ᶠ ε in 𝓝[>] (0 : ℝ), p - ε • ((0 : V), (1 : ℝ)) ∈ supportOf (closedStar Θ.cones δ) ∧
        p + ε • ((0 : V), (1 : ℝ)) ∈ supportOf (closedStar Θ.cones δ')

/-- A fan of `V × ℝ` is *collapsible* (README 3.1; Abramovich–Matsuki–Rashid, Definition 4.2)
when its circuit graph has no directed cycle. -/
def IsCollapsible {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V] {i : N →+ V}
    (Θ : Fan (liftLattice i)) : Prop :=
  ∀ δ : PointedCone ℝ (V × ℝ), ¬Relation.TransGen (CircuitEdge Θ) δ δ

/-- **Chains and cobordisms** (README 3.7; the fan form of Abramovich–Matsuki–Rashid,
Proposition 6.1, with Proposition 4.7 and Theorem 3.2). Two regular fans are joined by a chain
of elementary steps exactly when there is a simplicial, collapsible, π-nonsingular cobordism
between them; either side forces the two supports to be equal. By `exists_chain_of_support_eq`,
and by README 3.6 with `exists_piNonsingular_starSubdivisions`, both sides hold for any two
regular fans with the same support: the content of the equivalence lies in its two constructions,
the chain read off such a cobordism by collapsing its circuits one at a time (README 3.2) and the
cobordism built from a chain (README 3.4). -/
theorem reflTransGen_isElementaryStep_iff_exists_cobordism {N V : Type*} [AddCommGroup N]
    [AddCommGroup V] [Module ℝ V] {i : N →+ V} {Δ Δ' : Fan i} (hΔ : Δ.IsRegular)
    (hΔ' : Δ'.IsRegular) :
    Relation.ReflTransGen IsElementaryStep Δ Δ' ↔
      ∃ Θ : Fan (liftLattice i), IsCobordism Θ Δ Δ' ∧
        (∀ τ ∈ Θ.cones, PointedCone.IsSimplicial τ) ∧ IsCollapsible Θ ∧ IsPiNonsingular Θ := by
  sorry

/-! ## Layer 4: π-desingularization -/

/-- The cones of the star subdivision of a set of cones `S` at a point `x`
(ConeComplexesAndSubdivisions §3.3, in one fan): the cones of `S` not containing `x`, and the
cones `C + ℝ≥0 x` for the cones `C` of `S` not containing `x` that lie in a cone of `S`
containing `x`. -/
def starCones {W : Type*} [AddCommGroup W] [Module ℝ W] (S : Set (PointedCone ℝ W)) (x : W) :
    Set (PointedCone ℝ W) :=
  {C | C ∈ S ∧ x ∉ C} ∪
    {D | ∃ C ∈ S, x ∉ C ∧ (∃ E ∈ S, C ≤ E ∧ x ∈ E) ∧ D = C ⊔ PointedCone.hull ℝ {x}}

/-- **π-desingularization** (README 4.5; Abramovich–Matsuki–Rashid, Theorem 5.1; Włodarczyk
2009, Lemma 3.7.1 and §4; Włodarczyk 2003, Lemma 10.4.3; attributed to Morelli). Every
simplicial cobordism becomes, after finitely many star subdivisions at nonzero lattice points,
a simplicial π-nonsingular cobordism containing every π-independent π-nonsingular cone of the
original, and collapsible when the original is. -/
theorem exists_piNonsingular_starSubdivisions {N V : Type*} [AddCommGroup N] [AddCommGroup V]
    [Module ℝ V] {i : N →+ V} {Θ : Fan (liftLattice i)} {Δm Δp : Fan i}
    (hΘ : IsCobordism Θ Δm Δp) (hs : ∀ τ ∈ Θ.cones, PointedCone.IsSimplicial τ) :
    ∃ (l : ℕ) (T : Fin (l + 1) → Fan (liftLattice i)), T 0 = Θ ∧
      (∀ j : Fin l, ∃ n : N × ℤ, liftLattice i n ≠ 0 ∧
        (T j.succ).cones = starCones (T j.castSucc).cones (liftLattice i n)) ∧
      (∃ Δm' Δp' : Fan i, IsCobordism (T (Fin.last l)) Δm' Δp') ∧
      (∀ τ ∈ (T (Fin.last l)).cones, PointedCone.IsSimplicial τ) ∧
      IsPiNonsingular (T (Fin.last l)) ∧
      (∀ τ ∈ Θ.cones, IsPiIndependent τ → IsRegularCone i (τ.map (LinearMap.fst ℝ V ℝ)) →
        τ ∈ (T (Fin.last l)).cones) ∧
      (IsCollapsible Θ → IsCollapsible (T (Fin.last l))) := by
  sorry

/-! ## Layer 6: Factorization of regular fans -/

/-- **Relative factorization** (README 6.1; Abramovich–Temkin, Lemma 3.4.2, for the complex of a
regular fan; Abramovich–Karu–Matsuki–Włodarczyk, Theorem 2.7.1). If `Δ₀` is a regular fan and
`Δ₁` a regular fan that is a projective subdivision of `Δ₀`, there is a chain of regular fans
from `Δ₁` to `Δ₀`, each a projective subdivision of `Δ₀`, consecutive ones related by an
elementary step. -/
theorem exists_chain_of_isProjectiveSubdivision {N V : Type*} [AddCommGroup N]
    [AddCommGroup V] [Module ℝ V] {i : N →+ V} {Δ₀ Δ₁ : Fan i} (h₀ : Δ₀.IsRegular)
    (h₁ : Δ₁.IsRegular) (hp : IsProjectiveSubdivision Δ₁ Δ₀) :
    ∃ (l : ℕ) (F : Fin (l + 1) → Fan i), F 0 = Δ₁ ∧ F (Fin.last l) = Δ₀ ∧
      (∀ j, (F j).IsRegular ∧ IsProjectiveSubdivision (F j) Δ₀) ∧
      ∀ j : Fin l, IsElementaryStep (F j.castSucc) (F j.succ) := by
  sorry

/-- **Weak factorization of regular fans** (README 6.2; the fan form of
Abramovich–Matsuki–Rashid, Theorem 6.2; Abramovich–Karu–Matsuki–Włodarczyk, Theorem 2.7.1, for
the projectivity index). Two regular fans `Δ`, `Δ'` with the same support are joined by a chain
of regular fans, consecutive ones related by an elementary step, with an index `k` such that the
fans up to `k` are projective subdivisions of `Δ` and those from `k` on projective subdivisions
of `Δ'`; when `Δ` and `Δ'` are absolutely projective, so is every fan of the chain. -/
theorem exists_chain_of_support_eq {N V : Type*} [AddCommGroup N] [AddCommGroup V]
    [Module ℝ V] {i : N →+ V} {Δ Δ' : Fan i} (hΔ : Δ.IsRegular) (hΔ' : Δ'.IsRegular)
    (hsupp : Δ.support = Δ'.support) :
    ∃ (l : ℕ) (F : Fin (l + 1) → Fan i) (k : Fin (l + 1)), F 0 = Δ ∧ F (Fin.last l) = Δ' ∧
      (∀ j, (F j).IsRegular) ∧ (∀ j : Fin l, IsElementaryStep (F j.castSucc) (F j.succ)) ∧
      (∀ j, j ≤ k → IsProjectiveSubdivision (F j) Δ) ∧
      (∀ j, k ≤ j → IsProjectiveSubdivision (F j) Δ') ∧
      (IsAbsolutelyProjective Δ → IsAbsolutelyProjective Δ' →
        ∀ j, IsAbsolutelyProjective (F j)) := by
  sorry

end

end TauCetiRoadmap.ToricWeakFactorization
