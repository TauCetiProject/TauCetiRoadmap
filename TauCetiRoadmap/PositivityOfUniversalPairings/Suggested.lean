import Mathlib
import TauCeti.Geometry.Manifold.SmoothEmbedding.Basic

/-!
# Positivity of universal pairings: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states some of the
roadmap's key definitions and headline theorems against the pinned Mathlib and Tau Ceti, each
theorem with `sorry`; it is a collection of suggested forms, not an exhaustive checklist.

The abstract layer (Layer 1 of the README) is stated in full: gluing data, the universal pairing
on finitely supported complex combinations, positivity, diagonal dominance, the lexicographic
comparison lemma and the formal positivity of free commutative monoids with an involution.

The manifold statements use the unoriented bordism category of TopologicalQuantumFieldTheories,
whose definitions are copied below from that roadmap's `Suggested.lean` (open pull request
7151). The unoriented statements here are §§3.1 and 14.4 of the README.

The oriented headline, Calegari–Freedman–Walker's Theorem A (README §12.3), is not stated here.
The supplier's `Suggested.lean` writes only the unoriented carriers `BordObj`, `Bordism` and
`Bord`, without orientation data on objects or bordisms, and says that the oriented category "is
built the same way with orientations"; stating Theorem A would mean defining `Bord_n^SO`, its
composition and its dagger here, which is TopologicalQuantumFieldTheories §1.4's definition, not
this roadmap's. Its statement is `(bordGluingDataSO 3 S).IsPositive` for every closed oriented
surface `S`, with `bordGluingDataSO` defined as `bordGluingData` below with `rev` the orientation
reversal of closed oriented 3-manifolds, once the supplier exports the oriented carriers.

Calegari–Freedman–Walker's unoriented three-dimensional theorem 7.1 is not stated: it is not
proved here (README §13.1 and Scope and ownership).
-/

noncomputable section

open CategoryTheory MonoidalCategory Manifold Set
open scoped Manifold ContDiff

namespace TauCetiRoadmap.PositivityOfUniversalPairings

/-! ## Layer 1: abstract universal pairings -/

universe u

/-- 1.1 Gluing data: a type `X` of bounded objects (manifolds with boundary identified with a fixed
`S`), a type `Y` of closed objects, the gluing `glue a b = A ∪_S B̄`, and the reversal `rev` of
closed objects (orientation reversal; the identity in the unoriented case), with
`B ∪_S Ā = rev (A ∪_S B̄)`. -/
structure GluingData where
  /-- Bounded objects. -/
  X : Type u
  /-- Closed objects. -/
  Y : Type u
  /-- `glue a b = A ∪_S B̄`. -/
  glue : X → X → Y
  /-- Reversal of closed objects. -/
  rev : Y → Y
  rev_rev : ∀ y, rev (rev y) = y
  glue_swap : ∀ a b, glue b a = rev (glue a b)

namespace GluingData

variable (D : GluingData.{u})

/-- 1.1 The universal pairing `⟨v, w⟩ = Σ_{a,b} conj(v a) w b [B ∪_S Ā]`, conjugate-linear in the
first argument as in Mathlib. -/
def pairing (v w : D.X →₀ ℂ) : D.Y →₀ ℂ :=
  v.sum fun a c => w.sum fun b d => Finsupp.single (D.glue b a) (star c * d)

/-- 1.1 The pairing is positive when it has no nonzero lightlike vectors. -/
def IsPositive : Prop :=
  ∀ v : D.X →₀ ℂ, D.pairing v v = 0 → v = 0

/-- 1.2 A complexity on closed objects is diagonally dominant when every off-diagonal gluing is
strictly below one of the two doubles. -/
def IsDiagonallyDominant {O : Type*} [PartialOrder O] (c : D.Y → O) : Prop :=
  ∀ a b, a ≠ b → c (D.glue a b) < c (D.glue a a) ∨ c (D.glue a b) < c (D.glue b b)

/-- 1.2 Diagonal dominance implies positivity (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang,
Lemma 2.3; Calegari–Freedman–Walker, Lemma 2.5). -/
theorem isPositive_of_isDiagonallyDominant {O : Type*} [PartialOrder O] (c : D.Y → O)
    (hc : D.IsDiagonallyDominant c) : D.IsPositive := sorry

/-- 1.1 Positivity implies positivity of the pairing restricted along an injection of bounded
objects and a map of closed objects that commute with gluing; used to pass between `Ṁ(S)` and its
subsets. -/
theorem IsPositive.comap {D' : GluingData.{u}} (h : D.IsPositive) (f : D'.X → D.X)
    (hf : Function.Injective f) (g : D'.Y → D.Y)
    (hfg : ∀ a b, g (D'.glue a b) = D.glue (f a) (f b)) : D'.IsPositive := sorry

end GluingData

/-! ### 1.3 The lexicographic comparison lemma -/

/-- The nonincreasing list of a multiset. Lists carry Mathlib's lexicographic order, in which a
proper prefix is smaller: Calegari–Freedman–Walker's padding by `−∞` (Convention 3.10). -/
def desc {α : Type*} [LinearOrder α] (s : Multiset α) : List α :=
  s.sort (· ≥ ·)

/-- 1.3 The lexicographic comparison lemma. Free terms `R_A`, `R_B` enter the doubles twice and the
mixed gluing once each; paired terms `a j`, `b j`, `c j` satisfy the pairwise alternative. Then the
mixed list is strictly below the larger double unless everything agrees. -/
theorem desc_lt_max {α : Type*} [LinearOrder α] {J : Type*} [Fintype J]
    (RA RB : Multiset α) (a b c : J → α)
    (h : ∀ j, c j < max (a j) (b j) ∨ (a j = b j ∧ b j = c j))
    (hne : RA ≠ RB ∨ ∃ j, ¬ (a j = b j ∧ b j = c j)) :
    desc (RA + RB + (Finset.univ.val.map c)) <
      max (desc (RA + RA + Finset.univ.val.map a)) (desc (RB + RB + Finset.univ.val.map b)) :=
  sorry

/-- 1.3 Averaging: the special case without paired terms. -/
theorem desc_lt_max_of_add_eq {α : Type*} [LinearOrder α] (X Y Z : Multiset α)
    (h : X + Y = Z + Z) (hXY : X ≠ Y) : desc Z < max (desc X) (desc Y) := sorry

/-! ### 1.4 Free commutative monoids with an involution -/

/-- 1.4 The gluing data of a free commutative monoid `Multiset P` with an involution `σ` of the
generators: `glue a b = a + σ b`. -/
def multisetGluingData (P : Type u) (σ : P → P) (hσ : ∀ p, σ (σ p) = p) : GluingData.{u} where
  X := Multiset P
  Y := Multiset P
  glue a b := a + b.map σ
  rev y := y.map σ
  rev_rev y := by simp [Multiset.map_map, hσ]
  glue_swap a b := by simp [Multiset.map_map, hσ, add_comm]

/-- 1.4 Formal positivity of polynomial rings with an involution permuting the variables
(Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Lemma 3.2). -/
theorem isPositive_multisetGluingData (P : Type u) (σ : P → P) (hσ : ∀ p, σ (σ p) = p) :
    (multisetGluingData P σ hσ).IsPositive := sorry

/-! ## Supplier definitions copied verbatim

The following definitions are copied verbatim from the `Suggested.lean` of
TopologicalQuantumFieldTheories (open pull request 7151), owner TopologicalQuantumFieldTheories,
Layer 1. They are not this roadmap's definitions, and the section numbers in their docstrings
(1.1, 1.2, 1.4, 1.6) are TopologicalQuantumFieldTheories' sections, not this roadmap's. -/

/-- 1.1 A bundled closed `(n - 1)`-manifold: the objects of the `n`-dimensional bordism category.
The carrier lives in `Type`, in the bundled design of Mathlib's `SingularManifold`. -/
structure BordObj (n : ℕ) where
  /-- The underlying space. -/
  carrier : Type
  [top : TopologicalSpace carrier]
  [charted : ChartedSpace (EuclideanSpace ℝ (Fin (n - 1))) carrier]
  [isManifold : IsManifold (𝓡 (n - 1)) ∞ carrier]
  [compact : CompactSpace carrier]
  [t2 : T2Space carrier]

attribute [instance] BordObj.top BordObj.charted BordObj.isManifold BordObj.compact BordObj.t2

/-- 1.2 A bordism `W : M → N`: a compact `n`-manifold with boundary and two smooth embeddings of
the ends with disjoint ranges covering the boundary, in the shape of Tau Ceti's
`TauCeti.IsHomologyCobordism`. Collars are not part of the data. -/
structure Bordism {n : ℕ} [NeZero n] (M N : BordObj n) where
  /-- The total space. -/
  W : Type
  [top : TopologicalSpace W]
  [charted : ChartedSpace (EuclideanHalfSpace n) W]
  [isManifold : IsManifold (𝓡∂ n) ∞ W]
  [compact : CompactSpace W]
  [t2 : T2Space W]
  /-- The incoming end. -/
  ιIn : TauCeti.SmoothEmbedding (𝓡 (n - 1)) (𝓡∂ n) ∞ M.carrier W
  /-- The outgoing end. -/
  ιOut : TauCeti.SmoothEmbedding (𝓡 (n - 1)) (𝓡∂ n) ∞ N.carrier W
  disjoint_range : Disjoint (range ιIn) (range ιOut)
  range_union_range : range ιIn ∪ range ιOut = (𝓡∂ n).boundary W

/-- 1.4 The `n`-dimensional unoriented bordism category. Its objects are `BordObj n`; its
morphisms are diffeomorphism classes of bordisms relative to the ends. -/
def Bord (n : ℕ) : Type 1 := BordObj n

/-- 1.4 Composition is gluing along collars (GeometricTopology §1.3), identities are cylinders. -/
instance (n : ℕ) [NeZero n] : Category.{1} (Bord n) := sorry

/-- 1.6 Disjoint union. -/
instance (n : ℕ) [NeZero n] : MonoidalCategory (Bord n) := sorry

/-- 1.2 The reversed bordism `W† : N → M`, the same manifold with its ends exchanged. -/
def dagger {n : ℕ} [NeZero n] {M N : Bord n} (W : M ⟶ N) : N ⟶ M := sorry

/-! ## Layer 2: manifold pairings (unoriented) -/

/-- 2.1 The unoriented universal pairing of dimension `n` at a closed `(n - 1)`-manifold `S`:
bounded objects are bordisms `A : ∅ → S`, closed objects are closed `n`-manifolds `∅ → ∅`, and
`glue A B = A ≫ B†`, the closed manifold `A ∪_S B`. Reversal is the identity on closed manifolds,
since `W† = W` for `W : ∅ → ∅`. -/
def bordGluingData (n : ℕ) [NeZero n] (S : Bord n) : GluingData.{1} where
  X := 𝟙_ (Bord n) ⟶ S
  Y := 𝟙_ (Bord n) ⟶ 𝟙_ (Bord n)
  glue A B := A ≫ dagger B
  rev W := W
  rev_rev _ := rfl
  glue_swap _ _ := sorry

/-! ## Layer 3: dimensions one and two -/

/-- 3.1 The unoriented universal pairings of dimensions one and two are positive
(Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 2.1 and Remark 2.4). -/
theorem isPositive_bordGluingData_of_le_two (n : ℕ) [NeZero n] (hn : n ≤ 2) (S : Bord n) :
    (bordGluingData n S).IsPositive := sorry

/-! ## Layer 14: dimension four -/

/-- 14.4 The universal pairing of dimension four is not positive: there is a closed 3-manifold
`S` (the boundary of a cork) carrying a nonzero lightlike vector
(Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, §4). -/
theorem not_isPositive_bordGluingData_four : ∃ S : Bord 4, ¬ (bordGluingData 4 S).IsPositive :=
  sorry

end TauCetiRoadmap.PositivityOfUniversalPairings
