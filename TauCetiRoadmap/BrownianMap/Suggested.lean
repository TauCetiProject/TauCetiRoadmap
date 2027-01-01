import Mathlib
import TauCetiRoadmap.BrownianSnake.Suggested
import TauCetiRoadmap.GromovHausdorffProkhorov.Suggested
import TauCetiRoadmap.PositiveLabelledTrees.Suggested

/-!
# The Brownian map and uniform quadrangulations

**This file is not the roadmap.** The README is definitive. These proposed
interfaces use the snake supplier's exact codes, labelled trees, map classes,
scalings and law, and the measured-space supplier's class space and metric.
The PositiveLabelledTrees import pins the positive law, rooted classes and
forgetful map to the same definitions used by the discrete conditioning proof.
Theorems with `sorry` are targets. Finite graph presentations keep the original
tree addresses, suppress parallel edges and use distances only on active vertices.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal BoundedContinuousFunction unitInterval
open scoped Classical
open TauCetiRoadmap.ContinuumRandomTrees TauCetiRoadmap.BrownianSnake
open TauCetiRoadmap.PlanarMaps TauCetiRoadmap.BienaymeGaltonWatsonTrees
open TauCetiRoadmap.GromovHausdorffProkhorov
open TauCetiRoadmap.PositiveLabelledTrees (positiveLaw RootedQuad forgetMark)

namespace TauCetiRoadmap.BrownianMap

/-- §1.1. The ambient pair, before imposing compatibility. -/
abbrev Code := C(I, ℝ) × C(I, ℝ)

/-- §1.1. Continuous real functions of two times in the uniform topology. -/
abbrev Surface := C(I × I, ℝ)

/-- §1.1. Both closed arcs, including the wrap around the root. -/
def arcCost (z : C(I, ℝ)) (s t : I) : ℝ :=
  z s + z t - 2 * max (codingMin z s t)
    (min (codingMin z 0 (min s t)) (codingMin z (max s t) 1))

/-- §1.1. A continuous pseudometric on the time interval. -/
def IsSurfaceMetric (D : Surface) : Prop :=
  (∀ s : I, D (s, s) = 0) ∧ (∀ s t : I, D (s, t) = D (t, s)) ∧
  ∀ s t u : I, D (s, u) ≤ D (s, t) + D (t, u)

/-- §1.1. A chain has k+1 paid segments and k free tree moves. -/
def chainCosts (p : Code) (s t : I) (k : ℕ) : Set ℝ :=
  {r | ∃ u v : Fin (k+1) → I, u 0 = s ∧ v (Fin.last k) = t ∧
    (∀ i : Fin k, codingDist p.1 (v i.castSucc) (u i.succ) = 0) ∧
    r = ∑ i, arcCost p.2 (u i) (v i)}

/-- §1.1. The intrinsic distance, on contour representatives. -/
def star (p : Code) (s t : I) : ℝ :=
  sInf (⋃ k : ℕ, chainCosts p s t k)

/-- §1.1. Maximality, on the full code space. -/
theorem star_greatest (p : Code) : ∃ D : Surface,
    (∀ s t : I, D (s,t) = star p s t) ∧ IsSurfaceMetric D ∧
    (∀ s t : I, D (s,t) ≤ arcCost p.2 s t) ∧
    (∀ s t : I, codingDist p.1 s t = 0 → D (s,t) = 0) ∧
    ∀ B : Surface, IsSurfaceMetric B →
      (∀ s t : I, B (s,t) ≤ arcCost p.2 s t) →
      (∀ s t : I, codingDist p.1 s t = 0 → B (s,t) = 0) →
      ∀ s t : I, B (s,t) ≤ D (s,t) :=
  sorry

/-- §1.1. Radial distances are exact on compatible codes. -/
theorem star_radial (p : Code) (hp : Compatible p.1 p.2) (s : I) :
    star p s (firstArgmin p.2) = p.2 s - p.2 (firstArgmin p.2) :=
  sorry

/-- §1.2. The random surface has an unambiguous Borel construction. -/
def IsStarMap (F : Code → Surface) : Prop :=
  Measurable F ∧ ∀ (p : Code) (s t : I), F p (s,t) = star p s t

/-- §1.2. Compact minimization with each fixed number of segments. -/
theorem isClosed_chain_sublevel (k : ℕ) (r : ℝ) :
    IsClosed {x : Code × I × I | ∃ c ∈ chainCosts x.1 x.2.1 x.2.2 k, c ≤ r} :=
  sorry

/-- §1.2. A Borel realization in the uniform topology. -/
theorem existsUnique_starMap : ∃! F, IsStarMap F :=
  sorry

/-- §1.3. The quotient carries the pushforward of the prescribed probability. -/
def Presents {α : Type} [MeasurableSpace α] (m : Measure α) (d : α → α → ℝ)
    (X : GHPSpace) : Prop :=
  ∃ (R : GHPRep) (f : α → R.1), Quotient.mk GHPRep.setoid R = X ∧
    Function.Surjective f ∧ Measurable f ∧ m.map f = (R.2 : Measure R.1) ∧
    ∀ s t, dist (f s) (f t) = d s t

/-- §1.3. Measure the quotient by uniform contour time. -/
def IsProjection (Q : Surface → GHPSpace) : Prop :=
  Measurable Q ∧ ∀ D, IsSurfaceMetric D →
    Presents (volume : Measure I) (fun s t ↦ D (s,t)) (Q D)

/-- §1.3. Extension by any fixed class off the closed domain. -/
theorem exists_projection : ∃ Q, IsProjection Q :=
  sorry

/-- §1.3. Simultaneous parametrization controls both terms of the GHP cost. -/
theorem dist_projection_le {Q : Surface → GHPSpace} (hQ : IsProjection Q)
    {A B : Surface} (hA : IsSurfaceMetric A) (hB : IsSurfaceMetric B) :
    dist (Q A) (Q B) ≤ dist A B :=
  sorry

/-- §1.3. Remember finitely many marks in the distance array of a countable sample. -/
def markedProjection (Q : Surface → GHPSpace) {m : ℕ}
    (x : Surface × (Fin m → I) × (ℕ → I)) :
    GHPSpace × ((Fin m ⊕ ℕ) → (Fin m ⊕ ℕ) → ℝ) :=
  let t := Sum.elim x.2.1 x.2.2
  (Q x.1, fun i j ↦ x.1 (t i, t j))

/-- §1.3. Joint measurability and simultaneous control with the same marked times. -/
theorem marked_projection_spec {Q : Surface → GHPSpace} (hQ : IsProjection Q) (m : ℕ) :
    Measurable (markedProjection Q (m := m)) ∧
    ∀ A B : Surface, IsSurfaceMetric A → IsSurfaceMetric B →
      ∀ (u : Fin m → I) (v : ℕ → I),
        let a := markedProjection Q (A,u,v)
        let b := markedProjection Q (B,u,v)
        dist a.1 b.1 ≤ dist A B ∧ ∀ i j, |a.2 i j - b.2 i j| ≤ dist A B :=
  sorry

/-- §1.3. The law of the measured quotient of the snake's intrinsic distance. -/
def IsBrownianMapLaw (ν : Measure GHPSpace) : Prop :=
  IsProbabilityMeasure ν ∧ ∃ (μ : Measure Code) (F : Code → Surface) (Q : Surface → GHPSpace),
    IsSnakeLaw μ ∧ IsStarMap F ∧ IsProjection Q ∧ ν = μ.map (Q ∘ F)

/-- §1.3. The law is independent of every choice of realization and extension. -/
theorem existsUnique_brownianMapLaw : ∃! ν, IsBrownianMapLaw ν :=
  sorry

/-- §2.1. Tree addresses and the additional boundary vertices, including the mark. -/
abbrev Node := List ℕ ⊕ ℕ

/-- §2.1. Address at step i. The terminal visit is the root. -/
def vertex {n : ℕ} (x : LabelledTree n) (i : ℕ) : Node :=
  .inl (contourAddr x.1.1 i)

/-- §2.1. Integer label at step i. -/
def tag {n : ℕ} (x : LabelledTree n) (i : ℕ) : ℤ :=
  x.1.2 (contourAddr x.1.1 i)

/-- §2.1. Distance from the tree root to the mark. -/
def depth {n : ℕ} (x : LabelledTree n) : ℕ :=
  (1 - sInf (tag x '' Set.Iic (2*n))).toNat

/-- §2.1. Right side of the slit including the common endpoints. -/
def right (j : ℕ) : Node := if j = 0 then .inl [] else .inr j

/-- §2.1. First visits to new minima, then the mark, then isolated vertices. -/
def left {n : ℕ} (x : LabelledTree n) (j : ℕ) : Node :=
  if depth x ≤ j then .inr j
  else vertex x (sInf {i | i ≤ 2*n ∧ tag x i = -(j : ℤ)})

/-- §2.1. Cut arcs which would wrap strictly past the terminal visit. -/
def target {n : ℕ} (cut : Bool) (x : LabelledTree n) (i : ℕ) : Node := by
  classical
  let A := {j | j ≤ 2*n ∧ tag x j = tag x i - 1}
  exact if (A ∩ Set.Ioi i).Nonempty then vertex x (sInf (A ∩ Set.Ioi i))
    else if cut then .inr (1 - tag x i).toNat
    else if A.Nonempty then vertex x (sInf A) else .inr (depth x)

/-- §2.1. A zero-edge tree gets one auxiliary edge to the mark in either graph. -/
def graph {n : ℕ} (cut : Bool) (x : LabelledTree n) : SimpleGraph Node :=
  SimpleGraph.fromRel fun a b ↦
    (∃ i < 2*n, a = vertex x i ∧ b = target cut x i) ∨
    ((cut = true ∨ n = 0) ∧ ∃ j < depth x, a = right j ∧ b = right (j+1))

/-- §2.1. Gluing shortens distances, and the linear label bound works before gluing. -/
theorem cut_bounds {n : ℕ} (hn : 1 ≤ n) (x : LabelledTree n)
    (i j : ℕ) (hi : i ≤ 2*n) (hj : j ≤ 2*n) :
    let a := vertex x i
    let b := vertex x j
    let m := sInf (tag x '' Set.uIcc i j)
    (graph false x).dist a b ≤ (graph true x).dist a b ∧
    ((graph true x).dist a b : ℤ) ≤ tag x i + tag x j - 2*m + 2 ∧
    (graph false x).dist (vertex x 0) a = (graph true x).dist (vertex x 0) a ∧
    ∀ cut, (graph cut x).dist a (.inr (depth x)) = (tag x i + depth x).toNat :=
  sorry

/-- §2.2. Bilinear interpolation on all closed mesh cells. -/
def IsGrid {n : ℕ} (cut : Bool) (x : LabelledTree n) (D : Surface) : Prop :=
  ∀ i < 2*n, ∀ j < 2*n, ∀ s t : I,
    let a := 2 * (n : ℝ) * s - i
    let b := 2 * (n : ℝ) * t - j
    let d := fun k l ↦ labelScale n * ((graph cut x).dist (vertex x k) (vertex x l) : ℝ)
    a ∈ Set.Icc (0 : ℝ) 1 → b ∈ Set.Icc (0 : ℝ) 1 →
    D (s,t) = (1-a) * ((1-b) * d i j + b * d i (j+1)) +
      a * ((1-b) * d (i+1) j + b * d (i+1) (j+1))

/-- §2.2. One field per nonempty size. -/
abbrev Grids := (n : ℕ) → LabelledTree (n+1) → Surface

/-- §2.2. Every mesh admits one interpolant. -/
theorem existsUnique_grids (cut : Bool) :
    ∃! B : Grids, ∀ n x, IsGrid cut x (B n x) :=
  sorry

/-- §2.3. Ordered contours, closed distances and slit distances. -/
abbrev Sample := Code × Surface × Surface

/-- §2.3. Retain the size subsequence for comparison with the positive encoding. -/
def IsLimitAlong (ν : Measure Sample) (k : ℕ → ℕ) : Prop :=
  IsProbabilityMeasure ν ∧ ∃ B H : Grids,
    (∀ n x, IsGrid false x (B n x)) ∧ (∀ n x, IsGrid true x (H n x)) ∧
    StrictMono k ∧ ∀ F : Sample →ᵇ ℝ,
      Tendsto (fun m ↦ ∫ x : LabelledTree (k m + 1),
        F (scaledContours x, B (k m) x, H (k m) x) ∂uniformOn Set.univ)
        atTop (𝓝 (∫ x, F x ∂ν))

/-- §2.3. Weak limit along some deterministic subsequence. -/
def IsLimit (ν : Measure Sample) : Prop := ∃ k, IsLimitAlong ν k

/-- §2.3. Every sequence of sizes tending to infinity has a convergent subsequence. -/
theorem subseq_limit (l : ℕ → ℕ) (hl : Tendsto l atTop atTop) :
    ∃ (k : ℕ → ℕ) (ν : Measure Sample), StrictMono k ∧ IsLimitAlong ν (l ∘ k) :=
  sorry

/-- §2.3. The radial formula and order precede identification of null classes. -/
theorem limit_bounds {ν : Measure Sample} (hν : IsLimit ν) :
    IsSnakeLaw (ν.map Prod.fst) ∧ ∀ᵐ w ∂ν,
    IsSurfaceMetric w.2.1 ∧ IsSurfaceMetric w.2.2 ∧ ∀ s t : I,
    w.2.1 (s,t) ≤ star w.1 s t ∧ w.2.1 (s,t) ≤ w.2.2 (s,t) ∧
    w.2.2 (s,t) ≤ codingDist w.1.2 s t ∧
    (codingDist w.1.1 s t = 0 → w.2.2 (s,t) = 0) ∧
    w.2.1 (0,t) = w.2.2 (0,t) ∧
    w.2.1 (s,firstArgmin w.1.2) = w.1.2 s - w.1.2 (firstArgmin w.1.2) ∧
    w.2.2 (s,firstArgmin w.1.2) = w.2.1 (s,firstArgmin w.1.2) :=
  sorry

/-- §3.1. The array on a sequence of marked representatives. -/
def matrix (D : Surface) (u : ℕ → I) : ℕ → ℕ → ℝ := fun i j ↦ D (u i, u j)

/-- §3.1. Prepend the contour root and distinguished point. -/
def marked (w : Sample) (u : ℕ → I) : ℕ → I
  | 0 => 0
  | 1 => firstArgmin w.1.2
  | i + 2 => u i

/-- §3.1. Equality for entire sampled arrays retains the ambient measured space. -/
theorem marked_law {ν : Measure Sample} (hν : IsLimit ν)
    (P : Measure (ℕ → I)) (hP : IsProbabilityMeasure P)
    (hu : ∀ i : ℕ, P.map (fun x ↦ x i) = volume)
    (hi : iIndepFun (fun (i : ℕ) (x : ℕ → I) ↦ x i) P) :
    (ν.prod P).map (fun w ↦ matrix w.1.2.1 (marked w.1 w.2)) =
    (ν.prod P).map (fun w ↦ matrix w.1.2.1 w.2) :=
  sorry

/-- §3.2. Uniform in the centre and all small radii. -/
theorem ball_bounds {ν : Measure Sample} (hν : IsLimit ν)
    (δ : ℝ) (hδ : δ ∈ Set.Ioo (0 : ℝ) 1) :
    ∀ᵐ w ∂ν, ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ (s : I) (r : ℝ), r ∈ Set.Ioo (0 : ℝ) 1 →
      volume.real {t : I | w.2.1 (s,t) ≤ r} ≤ C * r ^ (4 - δ) ∧
      c * r ^ (4 + δ) ≤ volume.real {t : I | star w.1 s t < r} :=
  sorry

/-- §3.3. On the slit space only the linear arc can be used. -/
theorem zero_sets {ν : Measure Sample} (hν : IsLimit ν) :
    ∀ᵐ w ∂ν, ∀ s t : I,
    (w.2.1 (s,t) = 0 ↔ codingDist w.1.1 s t = 0 ∨ arcCost w.1.2 s t = 0) ∧
    (w.2.2 (s,t) = 0 ↔ codingDist w.1.1 s t = 0 ∨ codingDist w.1.2 s t = 0) ∧
    (star w.1 s t = 0 ↔ w.2.1 (s,t) = 0) :=
  sorry

/-- §3.4. The lift need not be continuous in the time coordinate. -/
def Travels (D : Surface) (s t : I) (g : ℝ → I) : Prop :=
  D (s,g 0) = 0 ∧ D (t,g (D (s,t))) = 0 ∧
  ∀ a ∈ Set.Icc 0 (D (s,t)), ∀ b ∈ Set.Icc 0 (D (s,t)), D (g a,g b) = |a-b|

/-- §3.4. Finite shortest paths give geodesics on both limiting quotients. -/
theorem geodesic {ν : Measure Sample} (hν : IsLimit ν) :
    ∀ᵐ w ∂ν, ∀ s t : I, (∃ g, Travels w.2.1 s t g) ∧ (∃ g, Travels w.2.2 s t g) :=
  sorry

/-- §3.4. The comparison uses the common quotient and no traversal estimates. -/
theorem holder_comparison {ν : Measure Sample} (hν : IsLimit ν)
    (δ : ℝ) (hδ : δ ∈ Set.Ioo (0 : ℝ) 1) :
    ∀ᵐ w ∂ν, ∃ C : ℝ, 0 < C ∧ ∀ s t : I, star w.1 s t ≤ C * w.2.1 (s,t) ^ (1-δ) :=
  sorry

/-- §4.1. First cyclic visit at a given drop below the starting label. -/
def descend (z : C(I, ℝ)) (s : I) (r : ℝ) : I := by
  classical
  let A := {t : I | z t = z s - r}
  exact if (A ∩ Set.Ici s).Nonempty then sInf (A ∩ Set.Ici s) else sInf A

/-- §4.1. The same descent is shortest for both metrics. -/
theorem simple_geodesic {ν : Measure Sample} (hν : IsLimit ν) :
    ∀ᵐ w ∂ν, ∀ s : I,
      let L := w.2.1 (s, firstArgmin w.1.2)
      let g := descend w.1.2 s
      Travels w.2.1 s (firstArgmin w.1.2) g ∧
      ∀ a ∈ Set.Icc 0 L, ∀ b ∈ Set.Icc 0 L, star w.1 (g a) (g b) = |a-b| :=
  sorry

/-- §4.2. Rooted coding limit. The constant label shift tends to zero, so the
unshifted interpolant can be used in the convergence hypothesis. -/
def IsRootLimitAlong (ν : Measure (Code × Surface)) (k : ℕ → ℕ) : Prop :=
  IsProbabilityMeasure ν ∧ ∃ B : Grids,
    (∀ n x, IsGrid false x (B n x)) ∧ StrictMono k ∧ ∀ F : Code × Surface →ᵇ ℝ,
      Tendsto (fun m ↦ ∫ x : LabelledTree (k m+1), F (scaledContours x, B (k m) x)
        ∂positiveLaw (k m+1) 1)
        atTop (𝓝 (∫ x, F x ∂ν))

/-- §4.2. A subsequential limit of the encoding rooted at the distinguished vertex. -/
def IsRootLimit (ν : Measure (Code × Surface)) : Prop := ∃ k, IsRootLimitAlong ν k

/-- §4.2. Extract further from any prescribed strictly increasing sequence of sizes. -/
theorem subseq_rootLimit (k : ℕ → ℕ) (hk : StrictMono k) :
    ∃ (l : ℕ → ℕ) (ρ : Measure (Code × Surface)), StrictMono l ∧ IsRootLimitAlong ρ (k ∘ l) :=
  sorry

/-- §4.2. Add one distinguished time before a sequence of sampling times. -/
def prependMark (s : I) (u : ℕ → I) : ℕ → I
  | 0 => s
  | i + 1 => u i

/-- §4.2. Match the root to the uniform mark on a common subsequence of sizes. -/
theorem root_matrix_transfer {ν : Measure Sample} {ρ : Measure (Code × Surface)}
    {k l : ℕ → ℕ} (hν : IsLimitAlong ν k) (hl : StrictMono l) (hρ : IsRootLimitAlong ρ (k ∘ l))
    (P : Measure (ℕ → I)) (hP : IsProbabilityMeasure P)
    (hu : ∀ i : ℕ, P.map (fun x ↦ x i) = volume)
    (hi : iIndepFun (fun (i : ℕ) (x : ℕ → I) ↦ x i) P) :
    (ρ.prod P).map (fun w ↦ matrix w.1.2 (prependMark 0 w.2)) =
    (ν.prod P).map (fun w ↦ matrix w.1.2.1 (prependMark (firstArgmin w.1.1.2) w.2)) :=
  sorry

/-- §4.2. Smallest representative among all lifts on the left. -/
def lowerLift (D : Surface) (U : I) (r : ℝ) : I :=
  sInf {t | ∃ g, Travels D 0 U g ∧ (∀ b ∈ Set.Icc 0 (D (0,U)), g b ≤ U) ∧ g r = t}

/-- §4.2. The range meets a deterministic interval. -/
def visits (D : Surface) (U u v : I) : Prop :=
  ∃ r ∈ Set.Icc 0 (D (0,U)), lowerLift D U r ∈ Set.Ioc u v

/-- §4.2. Geometric estimate after conditioning on a suffix. -/
theorem visit_bound {ν : Measure (Code × Surface)} (hν : IsRootLimit ν)
    (U : I) (hU : U ∈ Set.Ioo (0 : I) 1) (u₀ δ η : ℝ)
    (hu₀ : u₀ ∈ Set.Ioo (0 : ℝ) ((U : ℝ)/2)) (hδ : δ ∈ Set.Ioo (0 : ℝ) (u₀/2))
    (hη : 0 < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ u v : I, u₀ ≤ (u : ℝ) → u < v → v ≤ U →
      ∀ α : ℝ, 0 < α →
        ν.real {w | visits w.2 U u v ∧ η < w.1.1 u ∧
          (∀ a : ℝ≥0, (a : ℝ) ∈ Set.Icc (η/2) (w.1.1 u) →
            η < ancestralValue w.1.1 w.1.2 u a) ∧
          (∀ t : I, (t : ℝ) ∈ Set.Icc ((u : ℝ)-δ) (u : ℝ) → w.1.1 u - α < w.1.1 t)}
        ≤ C * α * ν.real {w | visits w.2 U u v} :=
  sorry

/-- §4.2. Rooted geodesics cannot split after sharing a positive initial segment
when traversed towards the root from the same endpoint. -/
theorem no_split {ν : Measure (Code × Surface)} (hν : IsRootLimit ν) :
    ∀ᵐ w ∂ν, ∀ (s : I) (g h : ℝ → I), Travels w.2 s 0 g → Travels w.2 s 0 h →
      ∀ ε : ℝ, 0 < ε → (∀ a ∈ Set.Icc 0 ε, w.2 (g a,h a) = 0) →
      ∀ a ∈ Set.Icc 0 (w.2 (s,0)), w.2 (g a,h a) = 0 :=
  sorry

/-- §4.3. All geodesics to the uniform mark, simultaneously in the starting point. -/
theorem all_simple {ν : Measure Sample} (hν : IsLimit ν) :
    ∀ᵐ w ∂ν, ∀ (s : I) (g : ℝ → I), Travels w.2.1 s (firstArgmin w.1.2) g →
      ∃ t : I, w.2.1 (s,t) = 0 ∧
      ∀ a ∈ Set.Icc 0 (w.2.1 (s,firstArgmin w.1.2)), w.2.1 (g a,descend w.1.2 t a) = 0 :=
  sorry

/-- §4.3. Uniqueness up to choice of time representatives. -/
def UniqueRoute (D : Surface) (s t : I) : Prop :=
  (∃ g, Travels D s t g) ∧ ∀ g h, Travels D s t g → Travels D s t h →
    ∀ a ∈ Set.Icc 0 (D (s,t)), D (g a,h a) = 0

/-- §4.3. The canonical pair and two independent volume points. -/
theorem typical_unique {ν : Measure Sample} (hν : IsLimit ν) :
    ∀ᵐ w ∂ν, UniqueRoute w.2.1 0 (firstArgmin w.1.2) ∧
      ∀ᵐ s ∂(volume : Measure I), ∀ᵐ t ∂(volume : Measure I), UniqueRoute w.2.1 s t :=
  sorry

/-- §5.1. Distances between opposite sides, starting at the tree root. -/
def across {n : ℕ} (x : LabelledTree n) (i j : ℕ) : ℝ :=
  (graph true x).dist (left x i) (right j)

/-- §5.1. Read the two banks from the mark, transposing on the left branch. -/
def crossing {n : ℕ} (y : LabelledTree n) (rev : Bool) (j l : ℕ) : ℝ :=
  if rev then across y (depth y - l) (depth y - j)
  else across y (depth y - j) (depth y - l)

/-- §5.1. Separation away from the seam endpoints. -/
theorem separation : ∃ ε η : ℝ, 0 < ε ∧ 0 < η ∧ ∀ᶠ n : ℕ in atTop,
    let h := (n : ℝ) ^ (1/4 : ℝ)
    η ≤ (uniformOn (Set.univ : Set (LabelledTree n))).real {x |
      (depth x : ℝ) ∈ Set.Icc (10*h) (11*h) ∧
      ∀ i j : ℕ, (i : ℝ) ∈ Set.Icc h (9*h) → (j : ℝ) ∈ Set.Icc h (9*h) →
        ε*h ≤ across x i j} :=
  sorry

/-- §5.2. Exact traversal at the root and approximate traversal near the mark.
On the second event, (17) holds in both orientations with the same error. -/
theorem traversal : ∃ a₀ : ℝ, 0 < a₀ ∧ ∀ a b c : ℝ, 0 < a → a < a₀ → 15*a < b → b < c →
    ∃ (η : ℝ) (δ : ℕ → ℝ), 0 < η ∧ Antitone δ ∧ Tendsto δ atTop (𝓝 0) ∧
    ∀ᶠ n : ℕ in atTop,
      let h := (n : ℝ) ^ (1/4 : ℝ)
      let i := ⌊a*h⌋₊
      let j := ⌊a*h/3⌋₊
      let P := uniformOn (Set.univ : Set (LabelledTree n))
      let nearMark := {x : LabelledTree n | (depth x : ℝ) ∈ Set.Ioo (b*h) (c*h) ∧
        crossing x false j j + (4*a/3 - δ n)*h ≤ crossing x false i i}
      η ≤ P.real {x | (depth x : ℝ) ∈ Set.Ioo (b*h) (c*h) ∧
        across x i i = across x j j + 2*((i : ℝ)-j)} ∧
      η ≤ P.real nearMark ∧
      ∀ x ∈ nearMark, ∀ rev : Bool, ∀ k ∈ Set.Icc j i, ∀ l ≤ i,
        crossing x rev j l + (k : ℝ) - j ≤ crossing x rev k l + δ n*h + 2 :=
  sorry

/-- §5.3. A label hit on the ancestral line, on either side of the contour. -/
def ancestorHit (p : Code) (r d : ℝ) (rev : Bool) : I :=
  let A := {s : I | p.2 s = p.2 0 - r}
  let t := if rev then sSup A else sInf A
  let B := {s : I | p.1 s = codingMin p.1 s t ∧ p.2 s = p.2 0 - r + d}
  if rev then sSup (B ∩ Set.Iic t) else sInf (B ∩ Set.Ici t)

/-- §5.3. Constants for the six strict tests. -/
structure Scales where
  K : ℕ
  a : ℝ
  b : ℝ
  b' : ℝ
  w : ℝ
  l : ℝ
  h : ℝ
  slack : ℝ

/-- §5.3. Here a,b,b',w correspond to α₁,α₂,α₂',α̃ in Le Gall. -/
def Scales.Valid (q : Scales) (α : ℝ) : Prop :=
  2 ≤ q.K ∧ 0 < q.a ∧ 0 < q.b ∧ 0 < q.b' ∧ 0 < q.w ∧
  2*q.a + q.w < α ∧ α/3 < q.b - q.b' ∧ q.b < q.a ∧
  2 < q.l ∧ q.l < q.h ∧ q.h < 4 ∧ q.b + q.h < q.a + q.l ∧
  q.slack ∈ Set.Ioo (0 : ℝ) 1 ∧
  (α/3)*(1+q.slack)^(1/4 : ℝ) < q.b - q.b' ∧
  (q.b + q.h)*(1+q.slack)^(1/4 : ℝ) < q.a + q.l ∧ q.a ≤ q.K * q.b'

/-- §5.3. One right-hand graft and control of the rest of the window. -/
def GoodScale (q : Scales) (p : Code) (r κ : ℝ) (k : ℕ) : Prop :=
  let d := ((q.K : ℝ)^k)⁻¹
  let s := descend p.2 0 r
  let t := ancestorHit p r (q.K*d) false
  let t' := ancestorHit p r ((q.K : ℝ)^2*d) false
  p.2 s = p.2 0 - r ∧ (s : ℝ) < 1-κ ∧ ∃ u v : I,
    t < u ∧ u < v ∧ v < t' ∧ (t' : ℝ) < 1-κ/2 ∧
    p.1 u = codingMin p.1 s v ∧ p.1 v = p.1 u ∧
    (∀ y ∈ Set.Ioo u v, p.1 u < p.1 y) ∧
    p.2 u - codingMin p.2 u v ∈ Set.Ioo ((q.b+q.h)*d) ((q.a+q.l)*d) ∧
    p.2 u ∈ Set.Ioo (p.2 0 - r + q.l*d) (p.2 0 - r + q.h*d) ∧
    p.2 0 - r - q.b'*d < min (codingMin p.2 s u) (codingMin p.2 v t') ∧
    (∃ y ∈ Set.Icc u t', codingMin p.1 s y = p.1 y ∧ p.2 y < p.2 0 - r + q.w*d) ∧
    (v : ℝ) - u ∈ Set.Ioo (d^4) ((1+q.slack)*d^4)

/-- §5.3. Weight on the window, with the entire contour reversed for the last-hit test. -/
def scaleWeight (q : Scales) (κ a r : ℝ) (L : ℕ) (rev : Bool) (x : Code) : ℝ :=
  let p := if rev then reverseCode x else x
  {y : Code | y.2 (descend y.2 0 r) = y.2 0 - r ∧ (descend y.2 0 r : ℝ) < 1-κ}.indicator
    (fun y ↦ a ^ ((Finset.Icc (L/2) L).filter (fun k ↦ GoodScale q y r κ k)).card) p

/-- §5.3. Countable tests suffice to locate a graft satisfying the six constraints. -/
theorem measurable_goodScale (q : Scales) (r κ : ℝ) (k : ℕ) :
    MeasurableSet {p : Code | GoodScale q p r κ k} :=
  sorry

/-- §5.3. Exponential control for dependent scales, uniform in the level. -/
theorem good_scales (μ : Measure Code) (hμ : IsSnakeLaw μ)
    (m A κ α : ℝ) (hm : m ∈ Set.Ioo (0 : ℝ) (1/2)) (hA : m < A)
    (hκ : κ ∈ Set.Ioo (0 : ℝ) (1/4)) (hα : α ∈ Set.Ioo (0 : ℝ) (1/10))
    (q : Scales) (hq : q.Valid α) (a : ℝ) (ha : a ∈ Set.Ioo (0 : ℝ) 1) :
    ∃ C b : ℝ, 0 < C ∧ b ∈ Set.Ioo (0 : ℝ) 1 ∧
      ∀ r ∈ Set.Icc m A, ∀ L : ℕ, (q.K : ℝ)^2 / (q.K : ℝ)^(L/2 : ℕ) < m →
      ∀ rev : Bool, Integrable (scaleWeight q κ a r L rev) μ ∧
        (∫ p, scaleWeight q κ a r L rev p ∂μ) ≤ C * b^L :=
  sorry

/-- §5.4. The right branch at height h is the whole suffix forest at this
ancestor, with the ancestor as root and the labels recentered. -/
def rightBranch {n m : ℕ} (x : LabelledTree n) (idx h i : ℕ) (y : LabelledTree m) : Prop :=
  let ht := fun j ↦ (contourAddr x.1.1 j).length
  h < ht idx ∧ IsLeast {j | idx ≤ j ∧ j ≤ 2*n ∧ ht j = h} i ∧
  IsGreatest {j | j ≤ 2*n ∧ vertex x j = vertex x i} (i + 2*m) ∧
  ∀ j ≤ 2*m, ht (i+j) = h + (contourAddr y.1.1 j).length ∧
    tag x (i+j) = tag x i + tag y j

/-- §5.4. At a last hit use the children preceding the active child.
The visit i is the end of the left branch. Keep the original planar order in y. -/
def leftBranch {n m : ℕ} (x : LabelledTree n) (idx h i : ℕ) (y : LabelledTree m) : Prop :=
  let ht := fun j ↦ (contourAddr x.1.1 j).length
  h < ht idx ∧ IsGreatest {j | j ≤ idx ∧ ht j = h} i ∧ 2*m ≤ i ∧
  IsLeast {j | j ≤ 2*n ∧ vertex x j = vertex x i} (i - 2*m) ∧
  ∀ j ≤ 2*m, ht (i-2*m+j) = h + (contourAddr y.1.1 j).length ∧
    tag x (i-2*m+j) = tag x i + tag y j

/-- §5.4. First or last index at the integer level, used only when a hit exists. -/
def hitIndex {n : ℕ} (x : LabelledTree n) (r : ℝ) (rev : Bool) : ℕ :=
  let A := {i | i ≤ 2*n ∧ tag x i = -⌊r / labelScale n⌋}
  if rev then sSup A else sInf A

/-- §5.4. Six discrete tests and a near-optimal crossing in the cut subtree. -/
def succeeds {n : ℕ} (x : LabelledTree n) (q : Scales) (α r : ℝ)
    (δ : ℕ → ℝ) (k : ℕ) (rev : Bool) : Prop :=
  let idx := hitIndex x r rev
  let d := ((q.K : ℝ)^k)⁻¹
  let a := labelScale n
  let b := -(⌊r / a⌋ : ℝ)
  let anc := fun h ↦ (x.1.2 ((contourAddr x.1.1 idx).take h) : ℝ)
  let ψ := fun z ↦ sSup {j | j ≤ (contourAddr x.1.1 idx).length ∧ b + z/a < anc j}
  let l := ψ ((q.K : ℝ)^2*d)
  let visitsAt := {j | j ≤ 2*n ∧ contourAddr x.1.1 j = (contourAddr x.1.1 idx).take l}
  let e := if rev then sInf visitsAt else sSup visitsAt
  let u := ⌊(1+q.slack)^(1/4 : ℝ) * (α/3)*d/a⌋₊
  let v := ⌊α*d/a⌋₊
  ∃ (m h i : ℕ) (y : LabelledTree m),
    (if rev then leftBranch x idx h i y else rightBranch x idx h i y) ∧ l < h ∧ h < ψ (q.K*d) ∧
    (depth y : ℝ) ∈ Set.Ioo ((q.b+q.h)*d/a) ((q.a+q.l)*d/a) ∧
    (tag x i : ℝ) ∈ Set.Ioo (b + q.l*d/a) (b + q.h*d/a) ∧
    (∀ j ∈ (if rev then Set.Icc e (i-2*m) ∪ Set.Icc i idx
                       else Set.Icc idx i ∪ Set.Icc (i+2*m) e),
      b - q.b'*d/a < (tag x j : ℝ)) ∧
    (∃ j ∈ Set.Ico l h, anc j < b + q.w*d/a) ∧
    (m : ℝ) ∈ Set.Ioo (d^4*n) ((1+q.slack)*d^4*n) ∧
    ∀ j ∈ Set.Ioc u v, ∀ j' ≤ v,
      crossing y rev u j' + (j : ℝ) - u ≤
        crossing y rev j j' + δ ⌊d^4*n⌋₊ * (n : ℝ)^(1/4 : ℝ) + 2

/-- §5.4. At fixed levels, the large-size limit precedes the large-window limit. -/
theorem traversal_window (m A κ : ℝ) (hm : m ∈ Set.Ioo (0 : ℝ) (1/2)) (hA : m < A)
    (hκ : κ ∈ Set.Ioo (0 : ℝ) (1/4)) :
    ∃ (α : ℝ) (q : Scales) (δ : ℕ → ℝ) (C b : ℝ),
      α ∈ Set.Ioo (0 : ℝ) (1/10) ∧ q.Valid α ∧ Antitone δ ∧ Tendsto δ atTop (𝓝 0) ∧
      0 < C ∧ b ∈ Set.Ioo (0 : ℝ) 1 ∧ ∀ r ∈ Set.Icc m A, ∀ L : ℕ,
      (q.K : ℝ)^2 / (q.K : ℝ)^(L/2 : ℕ) < m →
      ∀ rev : Bool,
      limsup (fun n : ℕ ↦ (uniformOn (Set.univ : Set (LabelledTree n))).real {x |
        let i := hitIndex x r rev
        tag x i = -⌊r / labelScale n⌋ ∧
        ((if rev then 2*n-i else i : ℕ) : ℝ) ≤ (1-κ)*2*n ∧
        ∀ k ∈ Set.Icc (L/2) L, ¬ succeeds x q α r δ k rev}) atTop ≤ C * b^L :=
  sorry

/-- §5.5. Subtree at a specified visit. -/
def descendants (p : Code) (u : I) : Set I :=
  {s | p.1 u = codingMin p.1 u s}

/-- §5.5. The local separation test at each end of the hit interval. -/
def Separated (p : Code) (D : Surface) (s u : I) : Prop :=
  ∀ t ∈ descendants p u, ∀ b : I, firstArgmin p.2 ∈ descendants p b →
    ∀ v ∈ descendants p u, D (s,v) < D (t,b)

/-- §5.5. Neither neighbour gives equality in the triangle inequality. -/
def Bad (D : Surface) (g : ℝ → I) (z : I) (r ε : ℝ) : Prop :=
  D (z,g r) < D (z,g (r+ε)) + ε ∧ D (z,g r) < D (z,g (r-ε)) + ε

/-- §5.5. Localization of Lemma 5.3. -/
def LocalFailure (w : Sample) (m κ r ε : ℝ) : Prop :=
  let p := w.1
  let D := w.2.1
  let g := descend p.2 0
  let a := ancestorHit p r m false
  let b := ancestorHit p r m true
  let t := firstArgmin p.2
  p.2 t ≤ p.2 0 - (r+ε) ∧ κ < (t : ℝ) ∧ (t : ℝ) < 1-κ ∧ t ∈ Set.Ioo a b ∧
  Separated p D (g r) a ∧ Separated p D (g r) b ∧
  ∃ z ∈ Set.Icc a b, Bad D g z r ε

/-- §5.5. Fixed interior parameters, with a uniform bound at all eligible levels. -/
theorem local_failure {ν : Measure Sample} (hν : IsLimit ν)
    (m A κ : ℝ) (hm : m ∈ Set.Ioo (0 : ℝ) (1/2)) (hA : m < A)
    (hκ : κ ∈ Set.Ioo (0 : ℝ) (1/4)) :
    ∃ C β : ℝ, 0 < C ∧ β ∈ Set.Ioo (0 : ℝ) 1 ∧
      ∀ r ∈ Set.Icc m A, ∀ ε ∈ Set.Ioo (0 : ℝ) m,
        ν.real {w | LocalFailure w m κ r ε} ≤ C * ε^β :=
  sorry

/-- §6.1. Interior dyadic indices. The cutoff u avoids the starting point. -/
def badIndices (D : Surface) (g : ℝ → I) (z : I) (u L : ℝ) (k : ℕ) : Finset ℕ :=
  let h := (2 : ℝ)^k
  (Finset.Ioo ⌊h*u⌋₊ ⌊h*L⌋₊).filter fun i ↦ Bad D g z (i/h) h⁻¹

/-- §6.1. A strictly positive saving suffices and can depend on the draw and cutoff. -/
def Sparse (D : Surface) (g : ℝ → I) (z : I) (u L : ℝ) : Prop :=
  ∃ β ∈ Set.Ioo (0 : ℝ) 1, Tendsto (fun k : ℕ ↦
    ((badIndices D g z u L k).card : ℝ) / ((2 : ℝ)^k)^(1-β)) atTop (𝓝 0)

/-- §6.1. From local traversal to few exceptional grid points. -/
theorem sparse_canonical {ν : Measure Sample} (hν : IsLimit ν)
    (u : ℝ) (hu : 0 < u) :
    ∀ᵐ w ∂ν, ∀ᵐ z ∂(volume : Measure I),
      Sparse w.2.1 (descend w.1.2 0) z u (w.2.1 (0,firstArgmin w.1.2)) :=
  sorry

/-- §6.2. Move the reference point to the label minimum and randomize the endpoints. -/
theorem sparse_typical {ν : Measure Sample} (hν : IsLimit ν)
    (u : ℝ) (hu : 0 < u) :
    ∀ᵐ w ∂ν, ∀ᵐ s ∂(volume : Measure I), ∀ᵐ t ∂(volume : Measure I),
      ∀ g, Travels w.2.1 s t g → Sparse w.2.1 g (firstArgmin w.1.2) u (w.2.1 (s,t)) :=
  sorry

/-- §6.2. Identification of every pair in a common probability-one event. -/
theorem identification {ν : Measure Sample} (hν : IsLimit ν) :
    ∀ᵐ w ∂ν, ∀ s t : I, w.2.1 (s,t) = star w.1 s t :=
  sorry

/-- §6.3. Joint convergence in uniform topology for the entire sequence. -/
theorem tendsto_distances {μ : Measure Code} (hμ : IsSnakeLaw μ)
    {F : Code → Surface} (hF : IsStarMap F)
    {B : Grids} (hB : ∀ n x, IsGrid false x (B n x))
    (f : Code × Surface →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x : LabelledTree (n+1), f (scaledContours x, B n x)
      ∂uniformOn Set.univ) atTop (𝓝 (∫ p, f (p,F p) ∂μ)) :=
  sorry

/-- §6.3. Forget the marked vertex and keep every graph vertex with weight 1/(n+3). -/
def IsQuadMap (Q : (n : ℕ) → PointedQuad (Nat.le_add_left 1 n) → GHPSpace) : Prop :=
  ∀ n (M : CombinatorialMap (Fin (4 * (n+1)))) (h : M.IsPlanar ∧ M.IsQuadrangulation)
    (d : Fin (4 * (n+1))),
    ∃ (R : GHPRep) (f : M.Vertex ≃ R.1),
      Quotient.mk GHPRep.setoid R = Q n (Quot.mk _ (⟨M,h⟩,d)) ∧
      (R.2 : Measure R.1) = uniformOn Set.univ ∧
      ∀ s t, dist (f s) (f t) = labelScale (n+1) * (M.dist s t : ℝ)

/-- §6.3. The class does not depend on the marked dart or the representative. -/
theorem existsUnique_quadMap : ∃! Q, IsQuadMap Q :=
  sorry

/-- §6.3. Compare the finite map to any continuous pseudometric on contour times.
Only the target surface is required to satisfy the triangle inequality. -/
theorem finite_comparison {Q : Surface → GHPSpace} (hQ : IsProjection Q)
    {A : (n : ℕ) → PointedQuad (Nat.le_add_left 1 n) → GHPSpace} (hA : IsQuadMap A)
    (n : ℕ) (f : LabelledTree (n+1) × Bool ≃ PointedQuad (Nat.le_add_left 1 n))
    (hf : IsCVSEquiv (Nat.le_add_left 1 n) f) (x : LabelledTree (n+1)) (b : Bool)
    {Dₙ B : Surface} (hD : IsGrid false x Dₙ) (hB : IsSurfaceMetric B) :
    dist (A n (f (x,b))) (Q B) ≤ dist Dₙ B + 8*labelScale (n+1) + 2/((n : ℝ)+3) :=
  sorry

/-- §6.3. Uniform planar quadrangulations converge in measured GHP. -/
theorem tendsto_brownianMap {μ : Measure Code} (hμ : IsSnakeLaw μ)
    {F : Code → Surface} (hF : IsStarMap F) {Q : Surface → GHPSpace} (hQ : IsProjection Q)
    {A : (n : ℕ) → PointedQuad (Nat.le_add_left 1 n) → GHPSpace} (hA : IsQuadMap A)
    (f : GHPSpace →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, f (A n x) ∂uniformOn Set.univ)
      atTop (𝓝 (∫ p, f (Q (F p)) ∂μ)) :=
  sorry

/-- §6.3. The finite set of rooted classes has the discrete σ-algebra. -/
scoped instance rootedQuadMeasurableSpace {n : ℕ} (hn : 1 ≤ n) :
    MeasurableSpace (RootedQuad hn) := ⊤

/-- §6.3. Rooted quadrangulations with no distinguished vertex. -/
abbrev RootedMaps := (n : ℕ) → RootedQuad (Nat.le_add_left 1 n) → GHPSpace

/-- §6.3. A class map agreeing with the pointed construction on each fiber. -/
def IsRootedQuadMap (A : RootedMaps) : Prop :=
  IsQuadMap (fun n q ↦ A n (forgetMark (Nat.le_add_left 1 n) q))

/-- §6.3. The measured class descends uniquely through forgetting the vertex. -/
theorem existsUnique_rootedQuadMap : ∃! A, IsRootedQuadMap A :=
  sorry

/-- §6.3. Measured convergence for uniform rooted quadrangulations. -/
theorem tendsto_rootedQuad_brownianMap {ν : Measure GHPSpace} (hν : IsBrownianMapLaw ν)
    {A : RootedMaps} (hA : IsRootedQuadMap A) (f : GHPSpace →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, f (A n x) ∂uniformOn Set.univ)
      atTop (𝓝 (∫ X, f X ∂ν)) :=
  sorry

/-- §6.3. The unmeasured Gromov–Hausdorff limit. -/
theorem tendsto_rootedQuad_gh {ν : Measure GHPSpace} (hν : IsBrownianMapLaw ν)
    {A : RootedMaps} (hA : IsRootedQuadMap A) (f : GromovHausdorff.GHSpace →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, f (GHPSpace.toGHSpace (A n x)) ∂uniformOn Set.univ)
      atTop (𝓝 (∫ X, f (GHPSpace.toGHSpace X) ∂ν)) :=
  sorry

/-- §6.4. The law for a pair of independent volume points. -/
theorem pair_law {μ : Measure Code} (hμ : IsSnakeLaw μ) :
    (μ.prod ((volume : Measure I).prod volume)).map
      (fun x ↦ star x.1 x.2.1 x.2.2) =
    (μ.prod (volume : Measure I)).map (fun x ↦ x.1.2 x.2 - x.1.2 (firstArgmin x.1.2)) :=
  sorry

/-- §6.4. Domination and one sampled distance identify other models. -/
theorem identification_of_pair_law (ν : Measure (Code × Surface)) [IsProbabilityMeasure ν]
    (hν : IsSnakeLaw (ν.map Prod.fst))
    (hle : ∀ᵐ w ∂ν, ∀ s t, w.2 (s,t) ≤ star w.1 s t)
    (heq : (ν.prod ((volume : Measure I).prod volume)).map
        (fun x ↦ x.1.2 (x.2.1,x.2.2)) =
      (ν.prod (volume : Measure I)).map (fun x ↦
        x.1.1.2 x.2 - x.1.1.2 (firstArgmin x.1.1.2))) :
    ∀ᵐ w ∂ν, ∀ s t, w.2 (s,t) = star w.1 s t :=
  sorry

end TauCetiRoadmap.BrownianMap
