import Mathlib

/-!
# Incidence geometry and the crossing lemma: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's eight headline
theorems against the pinned Mathlib, with the four definitions they need; every theorem is
`sorry` and every definition has a real body.

Points are elements of `ℝ × ℝ`. A straight-line drawing of a simple graph places the vertices at
distinct points so that no vertex lies on the closed segment of an edge it is not an end of; its
crossing count is the number of unordered pairs of vertex-disjoint edges whose closed segments
meet. A line is a set `{p | a * p.1 + b * p.2 = c}` with `(a, b) ≠ (0, 0)`, and the incidence
count of a finite set of points and a finite set of lines is the number of pairs `(p, ℓ)` with
`p ∈ ℓ`.
-/

open Pointwise

namespace TauCetiRoadmap.IncidenceGeometryAndTheCrossingLemma

/-! ## Layer 1: straight-line drawings and the crossing lemma -/

/-- 1.0 A straight-line drawing of a simple graph `G`: an injective placement of the vertices in
the plane such that no vertex lies on the closed segment joining the ends of an edge unless it is
one of those ends. -/
structure StraightLineDrawing {V : Type*} (G : SimpleGraph V) where
  /-- 1.0 The point at which each vertex is drawn. -/
  pos : V → ℝ × ℝ
  /-- 1.0 Distinct vertices are drawn at distinct points. -/
  injective : Function.Injective pos
  /-- 1.0 No vertex lies on the segment of an edge it is not an end of. -/
  not_mem_segment : ∀ ⦃u v w : V⦄, G.Adj u v → w ≠ u → w ≠ v →
    pos w ∉ segment ℝ (pos u) (pos v)

namespace StraightLineDrawing

variable {V : Type*} {G : SimpleGraph V}

/-- 1.0 The crossing count of a straight-line drawing: the number of unordered pairs of
vertex-disjoint edges whose closed segments have a common point. The set below consists of the
ordered pairs of such edges; it is symmetric and contains no pair `(e, e)`, so half its
cardinality is the number of unordered pairs. -/
noncomputable def crossingCount (D : StraightLineDrawing G) : ℕ :=
  Set.ncard {p : Sym2 V × Sym2 V | ∃ a b c d : V, G.Adj a b ∧ G.Adj c d ∧
      p = (s(a, b), s(c, d)) ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧
      (segment ℝ (D.pos a) (D.pos b) ∩ segment ℝ (D.pos c) (D.pos d)).Nonempty} / 2

variable [Fintype V] [DecidableRel G.Adj]

/-- 1.1 Edge bound for crossing-free drawings: a straight-line drawing of a simple graph on
`n ≥ 3` vertices with no crossing has at most `3 n - 6` edges. -/
theorem card_edgeFinset_add_six_le_of_crossingCount_eq_zero (hV : 3 ≤ Fintype.card V)
    (D : StraightLineDrawing G) (hD : D.crossingCount = 0) :
    G.edgeFinset.card + 6 ≤ 3 * Fintype.card V := by
  sorry

/-- 1.2 The linear crossing bound: every straight-line drawing of a simple graph with `n` vertices
and `e` edges has at least `e - 3 n` crossings. -/
theorem card_edgeFinset_le_crossingCount_add (D : StraightLineDrawing G) :
    G.edgeFinset.card ≤ D.crossingCount + 3 * Fintype.card V := by
  sorry

/-- 1.3 The crossing lemma: if `e ≥ 4 n`, every straight-line drawing has at least
`e ^ 3 / (64 n ^ 2)` crossings. -/
theorem crossing_lemma (D : StraightLineDrawing G)
    (he : 4 * Fintype.card V ≤ G.edgeFinset.card) :
    (G.edgeFinset.card : ℝ) ^ 3 / (64 * (Fintype.card V : ℝ) ^ 2) ≤ D.crossingCount := by
  sorry

end StraightLineDrawing

/-- 1.4 The complete graph on `n` vertices drawn at the points `(i, i ^ 2)` of the parabola is a
straight-line drawing with exactly `n.choose 4` crossings. -/
theorem exists_parabola_drawing_crossingCount_eq (n : ℕ) :
    ∃ D : StraightLineDrawing (⊤ : SimpleGraph (Fin n)),
      (∀ i, D.pos i = ((i : ℝ), (i : ℝ) ^ 2)) ∧ D.crossingCount = n.choose 4 := by
  sorry

/-! ## Layer 2: incidences of points and lines -/

/-- 2.0 A line of the plane: the zero set of `a * x + b * y - c` with `a` and `b` not both zero. -/
def IsLine (ℓ : Set (ℝ × ℝ)) : Prop :=
  ∃ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ ℓ = {p | a * p.1 + b * p.2 = c}

/-- 2.0 The number of incidences between a finite set of points and a finite set of lines: the
number of pairs `(p, ℓ)` with `p ∈ P`, `ℓ ∈ L` and `p ∈ ℓ`. -/
noncomputable def incidences (P : Finset (ℝ × ℝ)) (L : Finset (Set (ℝ × ℝ))) : ℕ :=
  ∑ ℓ ∈ L, ((P : Set (ℝ × ℝ)) ∩ ℓ).ncard

/-- 2.1 The Szemerédi–Trotter theorem with explicit constants: `m` points and `n` lines of the
plane have at most `4 (m n) ^ (2 / 3) + 4 m + n` incidences. -/
theorem szemeredi_trotter (P : Finset (ℝ × ℝ)) (L : Finset (Set (ℝ × ℝ)))
    (hL : ∀ ℓ ∈ L, IsLine ℓ) :
    (incidences P L : ℝ) ≤
      4 * ((P.card : ℝ) * L.card) ^ ((2 : ℝ) / 3) + 4 * P.card + L.card := by
  sorry

/-- 2.2 The exponent `2 / 3` cannot be lowered: for every `k` there are `2 k ^ 3` points and
`k ^ 3` lines with exactly `k ^ 4` incidences. -/
theorem exists_incidences_eq (k : ℕ) :
    ∃ (P : Finset (ℝ × ℝ)) (L : Finset (Set (ℝ × ℝ))), (∀ ℓ ∈ L, IsLine ℓ) ∧
      P.card = 2 * k ^ 3 ∧ L.card = k ^ 3 ∧ incidences P L = k ^ 4 := by
  sorry

/-- 2.3 Beck's theorem: there are constants `β > 0` and `c > 0` such that for every finite set
`P` of `n` points some line contains at least `β n` points of `P`, or at least `c n ^ 2` lines
contain two or more points of `P`. -/
theorem beck : ∃ β : ℝ, 0 < β ∧ ∃ c : ℝ, 0 < c ∧ ∀ P : Finset (ℝ × ℝ),
    (∃ ℓ, IsLine ℓ ∧ β * P.card ≤ ((P : Set (ℝ × ℝ)) ∩ ℓ).ncard) ∨
      c * (P.card : ℝ) ^ 2 ≤ {ℓ | IsLine ℓ ∧ 2 ≤ ((P : Set (ℝ × ℝ)) ∩ ℓ).ncard}.ncard := by
  sorry

/-- 2.4 Elekes's sum–product estimate: for a finite set `A` of reals,
`|A| ^ 5 ≤ 8192 max(|A + A|, |A · A|) ^ 4`. -/
theorem elekes_sum_product (A : Finset ℝ) :
    (A.card : ℝ) ^ 5 ≤ 8192 * ((max (A + A).card (A * A).card : ℕ) : ℝ) ^ 4 := by
  sorry

end TauCetiRoadmap.IncidenceGeometryAndTheCrossingLemma
