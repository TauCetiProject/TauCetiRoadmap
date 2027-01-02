import Mathlib
import TauCeti.Combinatorics.LatticePath.Crossing
import TauCeti.Combinatorics.NonintersectingPaths.Basic
import TauCeti.Combinatorics.Young.SkewTableau.Basic

/-!
# Nonintersecting paths and the Lindström–Gessel–Viennot lemma: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the headline theorems of the
roadmap against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions those statements need: the path matrix of a weighted quiver, vertex-disjoint path
systems and their total weight, the number of lattice paths with given step counts, the grid of
right and down steps with its weights, and a verbatim copy of the Hankel determinant of
SpecialFunctionsOrthogonalPolynomialsGeneral §2.4. The theorems of 2.4 and 2.5 on vertex-disjoint
families are stated on Tau Ceti's `TauCeti.Quiver.IsVertexDisjoint` and
`TauCeti.Quiver.disjointWeight`, which agree with the definitions of 1.1.

Every headline theorem of the README is stated here.
-/

namespace TauCetiRoadmap.NonintersectingPathsAndLGV

noncomputable section

open Quiver

/-! ## Layer 1: the lemma -/

section LGV

variable {V : Type*} [Quiver V] {R : Type*} [CommRing R]

/-- 1.1 The path matrix: its `(i, j)` entry is the total weight `∑ᶠ` of the paths from `a i` to
`b j`, the weight of a path being the product of its arrow weights. -/
def pathMatrix {n : ℕ} (w : ∀ {x y : V}, (x ⟶ y) → R) (a b : Fin n → V) :
    Matrix (Fin n) (Fin n) R :=
  Matrix.of fun i j => ∑ᶠ p : Path (a i) (b j), p.weight w

/-- 1.1 A family of paths, the `i`-th from `a i` to `b i`, is vertex-disjoint when no two of its
paths share a vertex, endpoints included. -/
def IsVertexDisjoint {n : ℕ} {a b : Fin n → V} (P : ∀ i, Path (a i) (b i)) : Prop :=
  Pairwise fun i j => (P i).vertices.Disjoint (P j).vertices

/-- 1.1 The total weight of the vertex-disjoint families of paths, the `i`-th from `a i` to
`b i`. -/
def disjointWeight {n : ℕ} (w : ∀ {x y : V}, (x ⟶ y) → R) (a b : Fin n → V) : R :=
  ∑ᶠ (P : ∀ i, Path (a i) (b i)) (_ : IsVertexDisjoint P), ∏ i, (P i).weight w

/-- 1.2 The Lindström–Gessel–Viennot lemma: if there are finitely many paths from each source
to each sink, the determinant of the path matrix is the signed total weight of the
vertex-disjoint families, the family of type `σ` running from `a (σ i)` to `b i`. -/
theorem det_pathMatrix {n : ℕ} (w : ∀ {x y : V}, (x ⟶ y) → R) (a b : Fin n → V)
    (hfin : ∀ i j, Finite (Path (a i) (b j))) :
    (pathMatrix w a b).det =
      ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • disjointWeight w (a ∘ σ) b := by
  sorry

end LGV

/-! ## Layer 2: lattice paths and binomial determinants -/

/-- 2.1 The Pascal matrix `(C(i, j))_{i, j ∈ ℕ}` is totally nonnegative. -/
theorem isTotallyNonneg_choose :
    (Matrix.of fun i j : ℕ => (i.choose j : ℤ)).IsTotallyNonneg := by
  sorry

/-- 2.2 For strictly increasing `a` and `b`, the binomial determinant `det (C(aᵢ, bⱼ))` is
positive exactly when `bᵢ ≤ aᵢ` for every `i`. -/
theorem det_choose_pos_iff {n : ℕ} {a b : Fin n → ℕ} (ha : StrictMono a) (hb : StrictMono b) :
    0 < (Matrix.of fun i j => ((a i).choose (b j) : ℤ)).det ↔ ∀ i, b i ≤ a i := by
  sorry

/-- 4.1, used from 2.3 on. The number of lattice paths with `h` east and `v` north unit steps:
`C(h + v, h)` when `h ≥ 0` and `v ≥ 0`, and `0` otherwise. -/
def latticePathCount (h v : ℤ) : ℕ :=
  if 0 ≤ h ∧ 0 ≤ v then (h + v).toNat.choose h.toNat else 0

/-- 2.3 A point of `ℕ × ℕ`, a vertex of the grid with right and down steps. It is a structure of its
own, so that no other quiver structure on `ℕ × ℕ` interferes. -/
@[ext] structure RightDownGrid where
  /-- The horizontal coordinate. -/
  x : ℕ
  /-- The height. -/
  y : ℕ
  deriving DecidableEq

namespace RightDownGrid

/-- 2.3 The unit steps: right, and down. -/
inductive Step : RightDownGrid → RightDownGrid → Type
  | right (i j : ℕ) : Step ⟨i, j⟩ ⟨i + 1, j⟩
  | down (i j : ℕ) : Step ⟨i, j + 1⟩ ⟨i, j⟩

instance : Quiver RightDownGrid := ⟨Step⟩

/-- 2.3 The reflection `(x, y) ↦ (x, -y)`, which turns right and down steps into east and north
steps. -/
def reflect (u : RightDownGrid) : ℤ × ℤ := (u.x, -u.y)

/-- 2.3 The level `x - y`, the sum of the coordinates of the reflected point. -/
def level (u : RightDownGrid) : ℤ := u.x - u.y

/-- 2.3 The step weights: `X j` for a right step at height `j`, and `1` for a down step. -/
def stepWeight (R : Type*) [CommSemiring R] :
    ∀ {u v : RightDownGrid}, (u ⟶ v) → MvPolynomial ℕ R
  | _, _, .right _ j => MvPolynomial.X j
  | _, _, .down _ _ => 1

/-- 2.3 **The reflection on paths**: paths with right and down steps are the north-east lattice
paths between the reflected endpoints, with the reflected vertices. -/
theorem exists_equiv_latticePath (u v : RightDownGrid) :
    ∃ e : Path u v ≃ {p : TauCeti.LatticePath u.level v.level //
        p.start = u.reflect ∧ p.finish = v.reflect},
      ∀ (P : Path u v) (z : RightDownGrid),
        z ∈ P.vertices ↔ ∃ i, (e P).1.vertex i = z.reflect := by
  sorry

/-- 2.3 Finitely many paths join two points, and their number is `latticePathCount`. -/
theorem finite_path_and_card (u v : RightDownGrid) :
    Finite (Path u v) ∧
      Nat.card (Path u v) = latticePathCount ((v.x : ℤ) - u.x) ((u.y : ℤ) - v.y) := by
  sorry

/-- 2.3 `h(m; c, d)`: the complete homogeneous polynomial of degree `m` in `x_d, …, x_c`, and `0`
when `m < 0` or `c < d`. -/
def intervalHsymm (R : Type*) [CommSemiring R] (m : ℤ) (c d : ℕ) : MvPolynomial ℕ R :=
  if 0 ≤ m ∧ d ≤ c then
    MvPolynomial.rename Subtype.val (MvPolynomial.hsymm (Finset.Icc d c) R m.toNat)
  else 0

/-- 2.3 **The path generating function**: the paths from `u` to `v` have total weight
`h(v.x - u.x; u.y, v.y)`. -/
theorem finsum_path_weight (R : Type*) [CommSemiring R] (u v : RightDownGrid) :
    ∑ᶠ p : Path u v, p.weight (stepWeight R) = intervalHsymm R ((v.x : ℤ) - u.x) u.y v.y := by
  sorry

/-- 2.4 **The crossing lemma**: a path that starts weakly left of and below another and ends weakly
right of and above it meets it. -/
theorem exists_mem_vertices_of_crossing {u v u' v' : RightDownGrid} (P : Path u v) (Q : Path u' v')
    (hs : u.x ≤ u'.x ∧ u.y ≤ u'.y) (ht : v'.x ≤ v.x ∧ v'.y ≤ v.y) :
    ∃ z, z ∈ P.vertices ∧ z ∈ Q.vertices := by
  sorry

/-- 2.4 **Monotone endpoints admit only the identity type**: if the coordinates of the sources
`(β i, γ i)` and of the sinks `(α i, δ i)` increase weakly with `i`, no family of type `σ ≠ 1` is
vertex-disjoint. -/
theorem not_isVertexDisjoint_of_monotone {n : ℕ} {α β γ δ : Fin n → ℕ} (hα : Monotone α)
    (hβ : Monotone β) (hγ : Monotone γ) (hδ : Monotone δ) {σ : Equiv.Perm (Fin n)} (hσ : σ ≠ 1)
    (P : ∀ i, Path (⟨β (σ i), γ (σ i)⟩ : RightDownGrid) ⟨α i, δ i⟩) :
    ¬ TauCeti.Quiver.IsVertexDisjoint P := by
  sorry

/-- 2.5 **Stanley's determinant** (EC1, Theorem 2.7.1), under the hypothesis that only the identity
type admits vertex-disjoint families. -/
theorem disjointWeight_eq_det (R : Type*) [CommRing R] {n : ℕ} (α β γ δ : Fin n → ℕ)
    (h : ∀ σ : Equiv.Perm (Fin n), σ ≠ 1 →
      ∀ P : ∀ i, Path (⟨β (σ i), γ (σ i)⟩ : RightDownGrid) ⟨α i, δ i⟩,
        ¬ TauCeti.Quiver.IsVertexDisjoint P) :
    TauCeti.Quiver.disjointWeight (stepWeight R) (fun i => (⟨β i, γ i⟩ : RightDownGrid))
        (fun i => ⟨α i, δ i⟩) =
      (Matrix.of fun i j => intervalHsymm R ((α j : ℤ) - β i) (γ i) (δ j)).det := by
  sorry

/-- 2.5 **Paths avoiding points** (EC1, Example 2.7.2): the number of paths from `(0, r)` to
`(s, 0)` through no point of the finite set `S` is the determinant of the numbers of paths between
the points `(0, r)`, `S` and the points `(s, 0)`, `S`. -/
theorem card_path_avoiding_eq_det (r s : ℕ) (S : Finset RightDownGrid) :
    (Nat.card {p : Path (⟨0, r⟩ : RightDownGrid) ⟨s, 0⟩ // ∀ z ∈ p.vertices, z ∉ S} : ℤ) =
      (Matrix.of fun i j : Option S =>
        (Nat.card (Path (i.elim ⟨0, r⟩ Subtype.val) (j.elim ⟨s, 0⟩ Subtype.val)) : ℤ)).det := by
  sorry

end RightDownGrid

/-! ## Layer 3: Catalan determinants -/

/-- 3.1 The Gessel–Viennot Catalan determinant: for `α : Fin n → ℕ`,
`det (C_{αᵢ + j}) = ∏_{i<j} (αⱼ − αᵢ) · ∏ᵢ (i + n)! (2αᵢ)! / ((2i)! αᵢ! (αᵢ + n)!)`. -/
theorem det_catalan_add {n : ℕ} (α : Fin n → ℕ) :
    (Matrix.of fun i j : Fin n => (catalan (α i + j) : ℚ)).det =
      (∏ i : Fin n, ∏ j ∈ Finset.Ioi i, ((α j : ℚ) - α i)) *
        ∏ i : Fin n, ((((i : ℕ) + n).factorial * (2 * α i).factorial : ℕ) : ℚ) /
          (((2 * (i : ℕ)).factorial * (α i).factorial * (α i + n).factorial : ℕ) : ℚ) := by
  sorry

/-- 3.2 (copied verbatim from SpecialFunctionsOrthogonalPolynomialsGeneral §2.4) The Hankel
determinant `Δ_n = det (m_(i+j))_{i,j<n}` of a sequence; `Δ₀ = 1`. -/
def hankelDet (m : ℕ → ℝ) (n : ℕ) : ℝ :=
  (Matrix.of fun i j : Fin n => m (i.val + j.val)).det

/-- 3.2 The Hankel determinants of the Catalan numbers: `det (C_{i+j}) = 1`,
`det (C_{i+j+1}) = 1` and `det (C_{i+j+2}) = n + 1` in size `n`. -/
theorem hankelDet_catalan (n : ℕ) :
    hankelDet (fun k => (catalan k : ℝ)) n = 1 ∧
      hankelDet (fun k => (catalan (k + 1) : ℝ)) n = 1 ∧
        hankelDet (fun k => (catalan (k + 2) : ℝ)) n = n + 1 := by
  sorry

/-! ## Layer 4: flagged skew tableaux -/

/-- 4.1 Flagged skew tableaux: for Young diagrams `inner ≤ outer`, `outer` with at most `n`
rows, and weakly increasing flags `b ≤ a`, the semistandard tableaux of shape `outer / inner`
whose entries in row `i` lie in `[b i, a i]` are counted by the determinant of the lattice-path
counts `latticePathCount (λᵢ − μⱼ − i + j) (aᵢ − bⱼ)`. -/
theorem card_flaggedSkewTableaux {n : ℕ} {inner outer : YoungDiagram} (hle : inner ≤ outer)
    (hn : outer.colLen 0 ≤ n) {a b : Fin n → ℕ} (ha : Monotone a) (hb : Monotone b)
    (hba : b ≤ a) :
    (Nat.card {T : TauCeti.SkewSemistandardYoungTableau inner outer //
        ∀ i : Fin n, ∀ j : ℕ, (i.1, j) ∈ outer → (i.1, j) ∉ inner →
          b i ≤ T i j ∧ T i j ≤ a i} : ℤ) =
      (Matrix.of fun i j : Fin n => (latticePathCount
        ((outer.rowLen i : ℤ) - inner.rowLen j - i + j) ((a i : ℤ) - b j) : ℤ)).det := by
  sorry

end

end TauCetiRoadmap.NonintersectingPathsAndLGV
