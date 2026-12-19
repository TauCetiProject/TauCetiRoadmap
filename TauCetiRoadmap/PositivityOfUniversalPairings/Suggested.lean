import Mathlib

/-!
# Positivity of universal pairings: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need.

Stated here: the abstract theory of Layer 1 of the README, in which every positivity theorem of the
roadmap is proved: gluing data and their universal pairing on finitely supported complex
combinations, positivity, diagonal dominance and the theorem that it implies positivity, the
lexicographic comparison lemma, and the formal positivity of free commutative monoids with an
involution.

Not statable at the pins:

- The universal pairings of manifolds and the theorems about them: positivity in dimensions one
  and two (README §3.1), for closed oriented 3-manifolds and along unions of 2-spheres (§3.2),
  Calegari–Freedman–Walker's Theorem A (§12.3), and the failure of positivity in dimension four
  (§14.4). Their carrier is the set `Ṁ_n(S)` of compact `n`-manifolds with boundary identified
  with `S`, up to diffeomorphism relative to `S`, with the gluing `A ∪_S B̄` as a map on these
  classes: the morphisms `∅ → S` of the bordism categories `Bord_n^O` and `Bord_n^SO` of
  TopologicalQuantumFieldTheories §1.4, which that roadmap also records as not statable at the
  pins. Tau Ceti glues two manifolds along their whole boundaries, with a smooth structure built
  from chosen collars (`TauCeti.BoundaryPushout.isManifold`), but neither library proves that the
  glued manifold is independent of the collars up to diffeomorphism, so the gluing is not a map on
  classes.
- The tangle pairing of knots (§3.2): Tau Ceti has smooth links up to ambient isotopy
  (`TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`), but neither library has one-string tangles
  in the ball up to isotopy relative to the boundary, or their gluing into knots.
- The positivity of the pairings of labelled graphs (§§4.3–4.4; Calegari–Freedman–Walker,
  Theorems 6.6–6.9): Mathlib's graphs (`SimpleGraph`, `Graph`) have no edge-ends (half-edges) at a
  vertex, so no symmetry groups of labelled vertices, and no cut points with a gluing along them.
- Hyperbolic gluing rigidity (§9.1): neither library has hyperbolic 3-manifolds with totally
  geodesic boundary or the real length spectrum.
- The statements on unitary TQFTs in dimension four (§§14.3, 14.5): they need unitary TQFTs on
  `Bord_4^SO`, which lacks the carrier of the first item.

Calegari–Freedman–Walker's unoriented three-dimensional theorem 7.1 is not a target of the
roadmap: its published sketch fails and no complete proof is known (README §13.1).
-/

noncomputable section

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

end TauCetiRoadmap.PositivityOfUniversalPairings
