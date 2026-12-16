import Mathlib
import TauCetiRoadmap.PlanarMaps.Suggested

/-!
# Peeling and the type I uniform infinite planar triangulation: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file gives the definitions and a
selection of the theorem signatures against the pinned Mathlib, with every definition given a real
body and every theorem target stated with `sorry`.

Conventions (README, Conventions). Finite maps are PlanarMaps' `CombinatorialMap` (rotation `σ`,
fixed-point-free involution `α`, face permutation `φ = σ * α`, the face of a dart lying on its
left). Maps on arbitrary dart types, finite or not, are `LocallyFiniteMap`s, with the same fields and
finite vertex cycles. A boundary face (the root face of a triangulation of the `p`-gon, the hole of
an explored map) is the face of its marked dart. Finite rooted maps are classes of connected maps on
`Fin (2 (n + 1))` rooted at `0` (PlanarMaps' `RootedClass`), together with the vertex map (`none`);
an explored map marks one dart of the class's chosen representative. Type I: loops and multiple
edges are allowed. The critical weight is `rc = 1 / (12 √3)` per vertex.

Why `TauCetiRoadmap.PlanarMaps.Suggested` is imported: PlanarMaps owns `CombinatorialMap`,
`RootedClass`, `IsPlanar`, `IsSimpleBoundaryTriangulation` and Krikun's count (`krikun`, 3.4), on
which every finite object here is built; Tau Ceti does not implement them at the pin.

Coverage. Stated here: the carriers and the ball, submap and realization relations, Polishness,
the convergence criteria and `ext_of_ball` (Layer 1); the type I counts, Krikun's formula in these
variables (a check, proved from PlanarMaps' `krikun`), the asymptotic count and the count-ratio
limit, the critical partition function, the Boltzmann disk and the root surgery (Layer 2); the
gluing relation with its existence and uniqueness, explored maps, fillings and containment with
their measurability and gluing count, fillings of one-ended maps, the peeling step with its
uniqueness in one-ended maps, and the exploration of a map (Layer 3); the perimeter step law, `h`,
the kernel and its checks (Layer 4); the exploration chain with the law of its explored maps and its
limit, hulls and uniqueness, the local limit theorem, the Markov property, the spatial Markov
property and the perimeter process, and the UIPT (Layer 5). Stated in the README only: the
comparison with PlanarMaps and the finiteness of balls (1.1), balls of large radius and planarity
of balls (1.2), injectivity of `ofRootedMap` and closedness of planar maps (1.3), the elementary
form of one-endedness (1.4), the generating function of `Z` (2.2), existence of loop insertions
(2.3), counts and planarity of glued maps, cutting and composition of gluings (3.1), the ball test,
independence of the mark and glued explored maps (3.2), separation, the shapes of a step and
reachability up to the mark (3.3; the last an interface for consumers), the finite peeling step
(3.4), the path probabilities of the `K`-chain (4.3), replay, the progress estimate and the
pathwise lemma (5.1), the stopped exploration, the Markov weights of hulls and the pointed hull
count (5.2), measurability of explorations (5.5), the range of the surgery (5.6), and the Checks.

Definitions and `sorryAx`. No definition, structure or instance depends on `sorryAx`; only the 46
theorem targets are `sorry`. `RootedMap.ball_zero` is proved here. `LocalMap.ofRootedMap` and
`LocalMap.loopInsert` return the vertex map if their ball sequence is not coherent; the checks
`LocalMap.ball_ofRootedMap` and `LocalMap.ball_loopInsert`, proved from the targets
`RootedMap.ball_ball` and `RootedMap.ball_loopInsert`, show this does not happen.
`perimeterPathLaw` and `explorationLaw` are the zero measure if their kernel is not Markov; the
targets `perimeterKernel_isMarkovKernel` and `peelingKernel_isMarkovKernel` (not instances)
exclude this. Three proved theorems depend on targets: these two checks, and
`triangulationCount_eq` (on PlanarMaps' `krikun`).
-/

noncomputable section

open Equiv Function MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

namespace TauCetiRoadmap.UniformInfinitePlanarTriangulation

open TauCetiRoadmap.PlanarMaps

/-! ## Layer 1: the local topology -/

/-- 1.1: a map on an arbitrary dart type: the rotation `σ`, the fixed-point-free involution `α`,
and finite vertex cycles. Faces are the cycles of `φ = σ * α` and may be infinite. -/
structure LocallyFiniteMap (D : Type) where
  /-- The rotation around vertices. -/
  σ : Perm D
  /-- The edge involution. -/
  α : Perm D
  /-- `α` is an involution. -/
  α_involutive : Function.Involutive α
  /-- `α` has no fixed point. -/
  α_free : ∀ d, α d ≠ d
  /-- Every vertex has finitely many darts. -/
  σ_periodic : ∀ d, ∃ k : ℕ, 0 < k ∧ (σ ^ k) d = d

namespace LocallyFiniteMap

variable {D : Type} (M : LocallyFiniteMap D)

/-- 1.1: the face permutation `φ = σ * α` (PlanarMaps' convention: the face of `d` is on its
left). -/
def facePerm : Perm D := M.σ * M.α

/-- 1.1: the vertices, the cycles of `σ`. -/
abbrev Vertex : Type := Quotient (Perm.SameCycle.setoid M.σ)

/-- 1.1: the vertex at which the dart `d` starts. -/
def vertexOf (d : D) : M.Vertex := Quotient.mk _ d

/-- 1.1: the degree of the face of `d`; `0` when this face is infinite. -/
def faceDegree (d : D) : ℕ := Function.minimalPeriod M.facePerm d

/-- 1.1: the graph on vertices (loops and multiplicities forgotten), as PlanarMaps' `graph`. -/
def graph : SimpleGraph M.Vertex :=
  SimpleGraph.fromRel fun x y ↦ ∃ d, M.vertexOf d = x ∧ M.vertexOf (M.α d) = y

/-- 1.1: connected: the graph is connected (in particular there is a vertex). -/
def IsConnected : Prop := M.graph.Connected

/-- 1.1: the extended graph distance from the vertex of `ρ` to the vertex of `d` (`⊤` when
unreachable). -/
def rootDist (ρ d : D) : ℕ∞ := M.graph.edist (M.vertexOf ρ) (M.vertexOf d)

/-- 1.1: the distance from the vertices of the face of `ρ` (the boundary) to the vertex of `d`. The
face is read by `SameCycle` (integer iterates), so that an infinite face counts in both
directions. -/
def boundaryDist (ρ d : D) : ℕ∞ := ⨅ (x : D) (_ : M.facePerm.SameCycle ρ x), M.rootDist x d

/-- 1.1: the darts of the ball of radius `r`: both darts of every edge with an endpoint at distance
`< r` from the root vertex. -/
def ballDarts (ρ : D) (r : ℕ) : Set D :=
  {d | M.rootDist ρ d < r ∨ M.rootDist ρ (M.α d) < r}

/-- 1.1: the face of `d` is simple of degree `p`: finite, of degree `p ≥ 1`, with `p` distinct
vertices. -/
def IsSimpleFace (d : D) (p : ℕ) : Prop :=
  0 < p ∧ M.faceDegree d = p ∧ ∀ i j : ℕ, i < p → j < p →
    M.vertexOf ((M.facePerm ^ i) d) = M.vertexOf ((M.facePerm ^ j) d) → i = j

/-- 2.1: a triangulation of the `p`-gon (type I): the root face is simple of degree `p`, every
other face has degree `3`. -/
def IsTriangulationOfPolygon (ρ : D) (p : ℕ) : Prop :=
  M.IsSimpleFace ρ p ∧ ∀ d, ¬ M.facePerm.SameCycle ρ d → M.faceDegree d = 3

/-- 3.2: a triangulation with a root face of perimeter `p₀` and one hole of perimeter `p`: two
distinct simple faces, every other face of degree `3`. -/
def IsTriangulationWithHole (ρ η : D) (p₀ p : ℕ) : Prop :=
  M.IsSimpleFace ρ p₀ ∧ M.IsSimpleFace η p ∧ ¬ M.facePerm.SameCycle ρ η ∧
    ∀ d, ¬ M.facePerm.SameCycle ρ d → ¬ M.facePerm.SameCycle η d → M.faceDegree d = 3

end LocallyFiniteMap

/-- 1.1: the first return of `f` to `S`: `f^(k+1) d` for the least `k` with `f^(k+1) d ∈ S`
(`d` itself if there is none). On a set of darts closed under `α`, the first return of `σ` is the
rotation of the submap. -/
def firstReturn {D : Type} (f : Perm D) (S : Set D) (d : D) : D := by
  classical
  exact if h : ∃ k : ℕ, (f ^ (k + 1)) d ∈ S then (f ^ (Nat.find h + 1)) d else d

/-- 1.1: a finite map (PlanarMaps) as a locally finite map. -/
def ofCombinatorialMap {D : Type} [Fintype D] [DecidableEq D] (M : CombinatorialMap D) :
    LocallyFiniteMap D where
  σ := M.σ
  α := M.α
  α_involutive := M.α_involutive
  α_free := M.α_free
  σ_periodic _ := ⟨orderOf M.σ, orderOf_pos M.σ, by rw [pow_orderOf_eq_one]; rfl⟩

/-- 1.2: rooted classes of connected maps with `n + 1` edges (PlanarMaps' `RootedClass`). -/
abbrev RootedClassOf (n : ℕ) : Type :=
  RootedClass (D := Fin (2 * (n + 1))) (fun M ↦ M.IsConnected) ⟨0, by omega⟩

/-- 1.2: the root dart `0`. -/
def rootDart (n : ℕ) : Fin (2 * (n + 1)) := ⟨0, by omega⟩

/-- 1.2: the chosen representative of a rooted class. By rigidity (PlanarMaps 1.3) a dart of the
class is a dart of this representative. -/
def RootedClassOf.rep {n : ℕ} (c : RootedClassOf n) : CombinatorialMap (Fin (2 * (n + 1))) :=
  (Quot.out c).1

/-- 1.2: finite rooted connected maps up to root-preserving relabelling, with the vertex map
`none`. -/
def RootedMap : Type := Option (Σ n : ℕ, RootedClassOf n)

/-- 1.2: every set of finite rooted maps is measurable. -/
instance : MeasurableSpace RootedMap := ⊤
/-- 1.2: the discrete topology. -/
instance : TopologicalSpace RootedMap := ⊥
instance : DiscreteTopology RootedMap := ⟨rfl⟩
instance : DiscreteMeasurableSpace RootedMap := ⟨fun _ ↦ MeasurableSpace.measurableSet_top⟩

/-- 1.2: there are finitely many maps on `Fin k`. -/
theorem finite_combinatorialMap (k : ℕ) : Finite (CombinatorialMap (Fin k)) :=
  Finite.of_injective (fun M : CombinatorialMap (Fin k) ↦ (M.σ, M.α)) (by
    rintro ⟨σ, α, _, _⟩ ⟨σ', α', _, _⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    rfl)

/-- 1.2: finite rooted maps form a countable set. -/
instance : Countable RootedMap := by
  have : ∀ n, Finite (RootedClassOf n) := fun n ↦ by
    have := finite_combinatorialMap (2 * (n + 1))
    unfold RootedClassOf RootedClass
    infer_instance
  unfold RootedMap
  infer_instance

/-- 1.2: planar finite rooted maps (the vertex map is planar). -/
def RootedMap.IsPlanar : RootedMap → Prop
  | none => True
  | some ⟨_, c⟩ => c.rep.IsPlanar

/-- 1.2: the number of vertices (`1` for the vertex map). -/
def RootedMap.vertexCount : RootedMap → ℕ
  | none => 1
  | some ⟨_, c⟩ => c.rep.vertexCount

namespace LocallyFiniteMap

variable {D : Type} (M : LocallyFiniteMap D)

/-- 1.1: `e` presents `N` as the submap of `M` on the dart set `S`: `e` is a bijection onto `S`,
commutes with `α`, and carries the rotation of `N` to the first return of `σ` to `S`. -/
def IsSubmapOn (S : Set D) {E : Type} (N : LocallyFiniteMap E) (e : E → D) : Prop :=
  Injective e ∧ Set.range e = S ∧
    ∀ x, e (N.α x) = M.α (e x) ∧ e (N.σ x) = firstReturn M.σ S (e x)

/-- 1.2: the rooted submap of `M` on `S`, rooted at `ρ`, is the finite rooted map `b`. -/
def IsRootedSubmap (S : Set D) (ρ : D) : RootedMap → Prop
  | none => S = ∅
  | some ⟨n, c⟩ => ∃ e : Fin (2 * (n + 1)) → D,
      M.IsSubmapOn S (ofCombinatorialMap c.rep) e ∧ e (rootDart n) = ρ

/-- 1.2: `b` is the ball `[M]_r` of `M` rooted at `ρ` (Curien, §2.1.2). -/
def IsBall (ρ : D) (r : ℕ) (b : RootedMap) : Prop := M.IsRootedSubmap (M.ballDarts ρ r) ρ b

/-- 1.2: **balls exist and are unique**, for every locally finite map, root and radius. -/
theorem existsUnique_isBall (ρ : D) (r : ℕ) : ∃! b : RootedMap, M.IsBall ρ r b :=
  sorry

/-- 1.4: a root-preserving isomorphism. -/
def IsRootedIso {D' : Type} (ρ : D) (M' : LocallyFiniteMap D') (ρ' : D') : Prop :=
  ∃ e : D ≃ D', e ρ = ρ' ∧ ∀ d, e (M.σ d) = M'.σ (e d) ∧ e (M.α d) = M'.α (e d)

end LocallyFiniteMap

/-- 1.2: the ball of radius `r` of a finite rooted map. -/
def RootedMap.ball (r : ℕ) : RootedMap → RootedMap
  | none => none
  | some ⟨n, c⟩ => by
      classical
      exact if h : ∃ b, (ofCombinatorialMap c.rep).IsBall (rootDart n) r b then h.choose else none

/-- 1.2: the only ball of radius `0` is the vertex map: no dart is at distance `< 0`. A check. -/
theorem LocallyFiniteMap.eq_none_of_isBall_zero {D : Type} (M : LocallyFiniteMap D) (ρ : D)
    {b : RootedMap} (h : M.IsBall ρ 0 b) : b = none := by
  rcases b with _ | ⟨n, c⟩
  · rfl
  · exfalso
    obtain ⟨e, ⟨_, hrange, _⟩, _⟩ := h
    have he : e (rootDart n) ∈ M.ballDarts ρ 0 := hrange ▸ Set.mem_range_self _
    simp [LocallyFiniteMap.ballDarts] at he

/-- 1.2: the ball of radius `0` is the vertex map. A check, proved from
`LocallyFiniteMap.eq_none_of_isBall_zero`. -/
theorem RootedMap.ball_zero (b : RootedMap) : RootedMap.ball 0 b = none := by
  rcases b with _ | ⟨n, c⟩
  · rfl
  · classical
    dsimp only [RootedMap.ball]
    exact dite_eq_right_iff.2 fun h ↦
      (ofCombinatorialMap c.rep).eq_none_of_isBall_zero _ h.choose_spec

/-- 1.2: **compatibility of balls**: `[[m]_R]_r = [m]_r` for `r ≤ R` (Curien, §2.1.2, p. 32). -/
theorem RootedMap.ball_ball {r R : ℕ} (h : r ≤ R) (b : RootedMap) :
    RootedMap.ball r (RootedMap.ball R b) = RootedMap.ball r b :=
  sorry

/-- 1.3: local maps: the coherent sequences of balls (Curien, §2.1.2, p. 32). -/
def LocalMap : Type := {b : ℕ → RootedMap // ∀ r, RootedMap.ball r (b (r + 1)) = b r}

/-- 1.3: the local topology: the subspace topology of the product of discrete spaces. -/
instance : TopologicalSpace LocalMap := instTopologicalSpaceSubtype
/-- 1.3: the product σ-algebra. -/
instance : MeasurableSpace LocalMap := Subtype.instMeasurableSpace

/-- 1.3: the product σ-algebra is the Borel σ-algebra. A check, not a target: instance search
proves it. -/
instance LocalMap.borelSpace : BorelSpace LocalMap := by
  unfold LocalMap
  infer_instance

namespace LocalMap

/-- 1.3: the ball of radius `r`. -/
def ball (T : LocalMap) (r : ℕ) : RootedMap := T.1 r

/-- 1.3: the vertex map, all of whose balls are `none`. -/
def vertexMap : LocalMap := ⟨fun _ ↦ none, fun _ ↦ rfl⟩

/-- 1.3: a finite rooted map as a local map, `m ↦ ([m]_r)_r`. The sequence is coherent by the
target `RootedMap.ball_ball`; the definition does not use it, and returns the vertex map if the
sequence is not coherent (`ball_ofRootedMap` shows this does not happen). -/
def ofRootedMap (b : RootedMap) : LocalMap := by
  classical
  exact if h : ∀ r, RootedMap.ball r (RootedMap.ball (r + 1) b) = RootedMap.ball r b then
    ⟨fun r ↦ RootedMap.ball r b, h⟩ else vertexMap

/-- 1.3: the balls of `ofRootedMap b` are those of `b`. A check, proved from `RootedMap.ball_ball`. -/
theorem ball_ofRootedMap (b : RootedMap) (r : ℕ) :
    (ofRootedMap b).ball r = RootedMap.ball r b := by
  have h : ∀ r, RootedMap.ball r (RootedMap.ball (r + 1) b) = RootedMap.ball r b :=
    fun r ↦ RootedMap.ball_ball (Nat.le_succ r) b
  have e : ofRootedMap b = ⟨fun r ↦ RootedMap.ball r b, h⟩ := dite_eq_left h
  rw [e]
  rfl

/-- 1.3: **the local space is Polish** (Curien, Prop. 2.3). -/
theorem polishSpace : PolishSpace LocalMap :=
  sorry

/-- 1.3: convergence is eventual agreement of every ball. -/
theorem tendsto_nhds_iff {T : ℕ → LocalMap} {S : LocalMap} :
    Tendsto T atTop (𝓝 S) ↔ ∀ r : ℕ, ∀ᶠ n in atTop, (T n).ball r = S.ball r :=
  sorry

/-- 1.3: **convergence in law is convergence of ball probabilities** (Curien, p. 33). -/
theorem tendsto_probabilityMeasure_iff {μ : ℕ → ProbabilityMeasure LocalMap}
    {ν : ProbabilityMeasure LocalMap} :
    Tendsto μ atTop (𝓝 ν) ↔ ∀ (r : ℕ) (b : RootedMap),
      Tendsto (fun n : ℕ ↦ (μ n : Measure LocalMap) {T | T.ball r = b}) atTop
        (𝓝 ((ν : Measure LocalMap) {T | T.ball r = b})) :=
  sorry

/-- 1.3: **Fatou's criterion** (Curien, Rem. 2.5): lower bounds on every ball probability suffice. -/
theorem tendsto_of_le_liminf {μ : ℕ → Measure LocalMap} [∀ n, IsProbabilityMeasure (μ n)]
    {ν : Measure LocalMap} [IsProbabilityMeasure ν]
    (h : ∀ (r : ℕ) (b : RootedMap),
      ν {T | T.ball r = b} ≤ liminf (fun n : ℕ ↦ μ n {T | T.ball r = b}) atTop)
    (r : ℕ) (b : RootedMap) :
    Tendsto (fun n : ℕ ↦ μ n {T | T.ball r = b}) atTop (𝓝 (ν {T | T.ball r = b})) :=
  sorry

/-- 1.3: **ball cylinders determine finite measures**. -/
theorem ext_of_ball {μ ν : Measure LocalMap} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : ∀ (r : ℕ) (b : RootedMap), μ {T | T.ball r = b} = ν {T | T.ball r = b}) : μ = ν :=
  sorry

/-- 1.3: planar local maps: every ball is planar. -/
def IsPlanar (T : LocalMap) : Prop := ∀ r, (T.ball r).IsPlanar

end LocalMap

/-- 1.4: `(M, ρ)` realizes the local map `T`: `M` is connected and its balls are those of `T`. -/
def IsRealization {D : Type} (M : LocallyFiniteMap D) (ρ : D) (T : LocalMap) : Prop :=
  M.IsConnected ∧ ∀ r, M.IsBall ρ r (T.ball r)

/-- 1.4: **realization**: every local map with at least one edge is realized by a connected
locally finite map on a countable dart type. -/
theorem LocalMap.exists_isRealization (T : LocalMap) (hT : T.ball 1 ≠ none) :
    ∃ (D : Type) (_ : Countable D) (M : LocallyFiniteMap D) (ρ : D), IsRealization M ρ T :=
  sorry

/-- 1.4: **realizations are unique** up to root-preserving isomorphism. -/
theorem IsRealization.isRootedIso {D D' : Type} {M : LocallyFiniteMap D} {ρ : D}
    {M' : LocallyFiniteMap D'} {ρ' : D'} {T : LocalMap} (h : IsRealization M ρ T)
    (h' : IsRealization M' ρ' T) : M.IsRootedIso ρ M' ρ' :=
  sorry

/-- 1.4: every connected locally finite rooted map realizes exactly one local map. -/
theorem LocallyFiniteMap.existsUnique_isRealization {D : Type} (M : LocallyFiniteMap D) (ρ : D)
    (hM : M.IsConnected) : ∃! T : LocalMap, IsRealization M ρ T :=
  sorry

/-- 1.4: a local map is one-ended: some realization has exactly one end (Mathlib's
`SimpleGraph.end`). -/
def LocalMap.IsOneEnded (T : LocalMap) : Prop :=
  ∃ (D : Type) (M : LocallyFiniteMap D) (ρ : D),
    IsRealization M ρ T ∧ M.graph.end.Nonempty ∧ M.graph.end.Subsingleton

/-! ## Layer 2: type I triangulations and the critical law -/

/-- 2.1: the number `a(n, p)` of rooted triangulations of the `p`-gon with simple boundary and `n`
inner vertices (type I), as PlanarMaps counts them in 3.4: classes on `Fin (2 E)`,
`E = 2 p + 3 n - 3`, rooted at `0` with the boundary on the left of the root. `a(0, 1) = 0`. -/
def triangulationCount (n p : ℕ) : ℕ :=
  if h : 4 ≤ 2 * p + 3 * n then
    Nat.card (RootedClass (D := Fin (2 * (2 * p + 3 * n - 3)))
      (fun M ↦ M.IsPlanar ∧ M.IsSimpleBoundaryTriangulation ⟨0, by omega⟩ p) ⟨0, by omega⟩)
  else 0

/-- 2.1: the triangulations of the `p`-gon with `n` inner vertices, as finite rooted maps. -/
def diskSet (n p : ℕ) : Set RootedMap :=
  {b | ∃ (k : ℕ) (c : RootedClassOf k), b = some ⟨k, c⟩ ∧ c.rep.IsPlanar ∧
    c.rep.IsSimpleBoundaryTriangulation (rootDart k) p ∧ c.rep.vertexCount = n + p}

/-- 2.1: `diskSet n p` is finite with `a(n, p)` elements. -/
theorem ncard_diskSet (n p : ℕ) :
    (diskSet n p).Finite ∧ (diskSet n p).ncard = triangulationCount n p :=
  sorry

/-- 2.1: **Krikun's formula** in this roadmap's variables. A check, not a target: it is
PlanarMaps 3.4, `krikun`, with its `m := p` and `p := n`, after unfolding `triangulationCount`. -/
theorem triangulationCount_eq (n p : ℕ) (hp : 1 ≤ p) (hnp : 2 ≤ p ∨ 1 ≤ n) :
    4 * n.factorial * (2 * p + n - 1).doubleFactorial * triangulationCount n p =
      4 ^ n * (2 * p + 3 * n - 5).doubleFactorial * p * Nat.choose (2 * p) p := by
  rw [triangulationCount, dite_eq_left (by omega)]
  exact krikun hp hnp

/-- 2.1: the critical weight `rc = 1 / (12 √3)`. -/
def rc : ℝ := 1 / (12 * Real.sqrt 3)

/-- 2.1: Krikun's constant `C(p) = 3^(p-2) p (2p)! / (4 √(2π) (p!)²)` (Budzinski, (5)). -/
def krikunConstant (p : ℕ) : ℝ :=
  (3 : ℝ) ^ p / 9 * p * (2 * p).factorial / (4 * Real.sqrt (2 * Real.pi) * (p.factorial : ℝ) ^ 2)

/-- 2.1: **the asymptotic count** `a(n, p) ~ C(p) (12 √3)^n n^(-5/2)` (Budzinski, (4)). At `p = 0`
both sides vanish. -/
theorem isEquivalent_triangulationCount (p : ℕ) :
    Asymptotics.IsEquivalent atTop (fun n : ℕ ↦ (triangulationCount n p : ℝ))
      (fun n : ℕ ↦ krikunConstant p * rc⁻¹ ^ n * (n : ℝ) ^ (-(5 / 2 : ℝ))) :=
  sorry

/-- 2.1: Budzinski's constants `C_p(λ_c) = 2√3 · 3^p · p · C(2p, p)` (Budzinski, (15)); they are
proportional to `krikunConstant p`. -/
def markovConstant (p : ℕ) : ℝ := 2 * Real.sqrt 3 * 3 ^ p * p * (Nat.choose (2 * p) p : ℝ)

/-- 2.1: **the count-ratio limit** of the hull count (Budzinski, proof of Prop. 12; CLG,
(12)–(13)): `(n + p₀ - m) a(n + p₀ - m, p) / (n a(n, p₀)) → (C_p / C_{p₀}) rc^(m - p₀)`. The
hypothesis `1 ≤ p₀` excludes the case where both sides are the junk value `x / 0 = 0`. -/
theorem tendsto_countRatio (p₀ p m : ℕ) (hp₀ : 1 ≤ p₀) (hm : p₀ ≤ m) :
    Tendsto (fun n : ℕ ↦ ((n + p₀ - m : ℕ) : ℝ) * triangulationCount (n + p₀ - m) p /
        ((n : ℝ) * triangulationCount n p₀)) atTop
      (𝓝 (markovConstant p / markovConstant p₀ * rc ^ (m - p₀))) :=
  sorry

/-- 2.2: the critical partition function `Z(p) = Σₙ a(n, p) rc^n` (named apart from PlanarMaps'
`diskPartition q ℓ`, which is opened here). -/
def criticalDiskPartition (p : ℕ) : ℝ≥0∞ :=
  ∑' n : ℕ, (triangulationCount n p : ℝ≥0∞) * ENNReal.ofReal rc ^ n

/-- 2.2: `Z(1) = (2 - √3) / 4` (BCK, (6)). -/
theorem criticalDiskPartition_one :
    criticalDiskPartition 1 = ENNReal.ofReal ((2 - Real.sqrt 3) / 4) :=
  sorry

/-- 2.2: `Z(p) = 6^p (2p - 5)!! / (8 √3 p!)` for `p ≥ 2`, with `(-1)!! = 1` (BCK, (6)). -/
theorem criticalDiskPartition_of_two_le {p : ℕ} (hp : 2 ≤ p) :
    criticalDiskPartition p =
      ENNReal.ofReal ((6 : ℝ) ^ p * (Nat.doubleFactorial (2 * p - 5) : ℝ) /
        (8 * Real.sqrt 3 * (p.factorial : ℝ))) :=
  sorry

/-- 2.2: the critical Boltzmann law on triangulations of the `p`-gon: mass `rc^n / Z(p)` on each
triangulation with `n` inner vertices. -/
def boltzmannDisk (p : ℕ) : Measure RootedMap :=
  (criticalDiskPartition p)⁻¹ • Measure.sum fun n : ℕ ↦
    (ENNReal.ofReal rc ^ n) • Measure.count.restrict (diskSet n p)

/-- 2.3: finite rooted triangulations of the sphere with `N` vertices (type I). -/
def sphereSet (N : ℕ) : Set RootedMap :=
  {b | ∃ (k : ℕ) (c : RootedClassOf k), b = some ⟨k, c⟩ ∧ c.rep.IsPlanar ∧
    (∀ d, c.rep.faceDegree d = 3) ∧ c.rep.vertexCount = N}

/-- 2.3: the root surgery: `M'` (root `ρ'`) is `M` (root `ρ`) with its root edge doubled and a loop
inserted between the two copies (BCK, §2.2, Fig. 5; Krikun, §1.3). The loop `ρ'` bounds a face of
degree `1` on its left; `ℓ̄ = α ρ'`, `e = φ ℓ̄` and `x = φ e` are the three darts of the new
triangle. `j` keeps every face and every edge, except that the old root edge now pairs `ρ` with `x`,
and the dart `α ρ` is carried to the new copy `α e`. -/
def IsLoopInsertion {D D' : Type} (M : LocallyFiniteMap D) (ρ : D) (M' : LocallyFiniteMap D')
    (ρ' : D') (j : D → D') : Prop :=
  let ℓ := M'.α ρ'
  let e := M'.facePerm ℓ
  let x := M'.facePerm e
  Injective j ∧ [ρ', ℓ, e, x].Nodup ∧ (∀ z, z ∉ Set.range j ↔ z = ρ' ∨ z = ℓ ∨ z = e ∨ z = x) ∧
    M'.facePerm ρ' = ρ' ∧ M'.facePerm x = ℓ ∧ (∀ d, M'.facePerm (j d) = j (M.facePerm d)) ∧
    (∀ d, d ≠ ρ → d ≠ M.α ρ → M'.α (j d) = j (M.α d)) ∧ M'.α (j ρ) = x ∧ j (M.α ρ) = M'.α e

/-- 2.3: the root surgery on finite rooted maps (the vertex map is sent to itself). -/
def RootedMap.loopInsert : RootedMap → RootedMap
  | none => none
  | some ⟨n, c⟩ => by
      classical
      exact if h : ∃ (k : ℕ) (c' : RootedClassOf k) (j : Fin (2 * (n + 1)) → Fin (2 * (k + 1))),
          IsLoopInsertion (ofCombinatorialMap c.rep) (rootDart n) (ofCombinatorialMap c'.rep)
            (rootDart k) j
        then some ⟨h.choose, h.choose_spec.choose⟩ else none

/-- 2.3: **the surgery is a bijection** from rooted sphere triangulations with `N ≥ 3` vertices onto
triangulations of the `1`-gon with `N - 1` inner vertices (BCK, §2.2; CLG, Fig. 2). -/
theorem bijOn_loopInsert {N : ℕ} (hN : 3 ≤ N) :
    Set.BijOn RootedMap.loopInsert (sphereSet N) (diskSet (N - 1) 1) :=
  sorry

/-- 2.3: the surgery commutes with balls of positive radius. -/
theorem RootedMap.ball_loopInsert {r : ℕ} (hr : 1 ≤ r) (b : RootedMap) :
    RootedMap.ball r (RootedMap.loopInsert b) = RootedMap.loopInsert (RootedMap.ball r b) :=
  sorry

/-- 2.3: the balls of the surgered local map: `none` at radius `0`, the surgery of `[T]_r` at
radius `r ≥ 1`. -/
def LocalMap.loopInsertBall (T : LocalMap) : ℕ → RootedMap
  | 0 => none
  | r + 1 => RootedMap.loopInsert (T.ball (r + 1))

/-- 2.3: the surgery on local maps. The sequence `loopInsertBall` is coherent by
`RootedMap.ball_zero` and the target `RootedMap.ball_loopInsert`; the definition does not use them,
and returns the vertex map if the sequence is not coherent (`LocalMap.ball_loopInsert` shows this
does not happen). -/
def LocalMap.loopInsert (T : LocalMap) : LocalMap := by
  classical
  exact if h : ∀ r, RootedMap.ball r (T.loopInsertBall (r + 1)) = T.loopInsertBall r then
    ⟨T.loopInsertBall, h⟩ else LocalMap.vertexMap

/-- 2.3: the balls of the surgered local map are `loopInsertBall`. A check, proved from
`RootedMap.ball_zero` and `RootedMap.ball_loopInsert`. -/
theorem LocalMap.ball_loopInsert (T : LocalMap) (r : ℕ) :
    T.loopInsert.ball r = T.loopInsertBall r := by
  have h : ∀ r, RootedMap.ball r (T.loopInsertBall (r + 1)) = T.loopInsertBall r := by
    intro r
    rcases r with _ | r
    · exact RootedMap.ball_zero _
    · show RootedMap.ball (r + 1) (RootedMap.loopInsert (T.ball (r + 1 + 1))) =
        RootedMap.loopInsert (T.ball (r + 1))
      rw [RootedMap.ball_loopInsert (Nat.le_add_left 1 r)]
      exact congrArg RootedMap.loopInsert (T.2 (r + 1))
  have e : T.loopInsert = ⟨T.loopInsertBall, h⟩ := dite_eq_left h
  rw [e]
  rfl

/-- 2.3: the surgery on local maps is continuous and injective. -/
theorem LocalMap.continuous_loopInsert :
    Continuous LocalMap.loopInsert ∧ Injective LocalMap.loopInsert :=
  sorry

/-! ## Layer 3: gluing and peeling -/

/-- 3.1: the darts off the face of `η`: those that a gluing into this face keeps. -/
def LocallyFiniteMap.offFace {D : Type} (M : LocallyFiniteMap D) (η : D) : Set D :=
  {d | ¬ M.facePerm.SameCycle η d}

/-- 3.1: **gluing along a hole**. `G` is obtained by gluing `F` (rooted at `r'`, whose face is the
boundary) into the face of `η` in `M` (the hole). Domain: the hole and the boundary are simple faces
of one degree `p ≥ 1`, and the hole is genuine (the opposite darts of its darts lie off it); the
filling may be the single edge. The darts of `G` are the surviving darts of `M` (off the hole, by
`iM`) and of `F` (off the boundary, by `iF`), jointly bijectively; faces are kept, edges inside each
piece are kept, and the edge of `M` across `φ⁻ʲ η` is glued to the edge of `F` across `φʲ r'`
(orientations reverse; the root of `F` meets `η`). When `F` is the single edge (the digon filled
trivially), the two sides of the hole are identified (last clause). -/
def IsGluing {D E D' : Type} (M : LocallyFiniteMap D) (η : D) (F : LocallyFiniteMap E) (r' : E)
    (G : LocallyFiniteMap D') (iM : M.offFace η → D') (iF : F.offFace r' → D') : Prop :=
  (∃ p, M.IsSimpleFace η p ∧ F.IsSimpleFace r' p) ∧
  (∀ d, M.facePerm.SameCycle η d → M.α d ∈ M.offFace η) ∧
  Injective iM ∧ Injective iF ∧ (∀ d x, iM d ≠ iF x) ∧
  (∀ z, (∃ d, iM d = z) ∨ ∃ x, iF x = z) ∧
  (∀ d d' : M.offFace η, d'.1 = M.facePerm d.1 → G.facePerm (iM d) = iM d') ∧
  (∀ x x' : F.offFace r', x'.1 = F.facePerm x.1 → G.facePerm (iF x) = iF x') ∧
  (∀ d d' : M.offFace η, d'.1 = M.α d.1 → G.α (iM d) = iM d') ∧
  (∀ x x' : F.offFace r', x'.1 = F.α x.1 → G.α (iF x) = iF x') ∧
  (∀ (j : ℕ) (d : M.offFace η) (x : F.offFace r'), d.1 = M.α ((M.facePerm⁻¹ ^ j) η) →
    x.1 = F.α ((F.facePerm ^ j) r') → G.α (iM d) = iF x) ∧
  (∀ (j k : ℕ) (d d' : M.offFace η), F.α ((F.facePerm ^ j) r') = (F.facePerm ^ k) r' →
    d.1 = M.α ((M.facePerm⁻¹ ^ j) η) → d'.1 = M.α ((M.facePerm⁻¹ ^ k) η) → G.α (iM d) = iM d')

/-- 3.1: **gluings exist**, for a genuine simple hole and a simple boundary of one degree (the
single edge allowed as filling). -/
theorem exists_isGluing {D E : Type} (M : LocallyFiniteMap D) (η : D) (F : LocallyFiniteMap E)
    (r' : E) {p : ℕ} (hM : M.IsSimpleFace η p) (hF : F.IsSimpleFace r' p)
    (hη : ∀ d, M.facePerm.SameCycle η d → M.α d ∈ M.offFace η) :
    ∃ (D' : Type) (G : LocallyFiniteMap D') (iM : M.offFace η → D') (iF : F.offFace r' → D'),
      IsGluing M η F r' G iM iF :=
  sorry

/-- 3.1: **gluings are unique** up to the isomorphism fixing the images of the surviving darts. -/
theorem IsGluing.exists_equiv {D E D' D'' : Type} {M : LocallyFiniteMap D} {η : D}
    {F : LocallyFiniteMap E} {r' : E} {G : LocallyFiniteMap D'} {G' : LocallyFiniteMap D''}
    {iM : M.offFace η → D'} {iF : F.offFace r' → D'} {iM' : M.offFace η → D''}
    {iF' : F.offFace r' → D''} (h : IsGluing M η F r' G iM iF)
    (h' : IsGluing M η F r' G' iM' iF') :
    ∃ e : D' ≃ D'', (∀ d, e (iM d) = iM' d) ∧ (∀ x, e (iF x) = iF' x) ∧
      ∀ z, e (G.σ z) = G'.σ (e z) ∧ e (G.α z) = G'.α (e z) :=
  sorry

/-- 3.2: finite rooted maps with one marked dart of the chosen representative. -/
def MarkedMap : Type := Σ n : ℕ, RootedClassOf n × Fin (2 * (n + 1))

namespace MarkedMap

/-- 3.2: the representative, as a locally finite map. -/
def map (x : MarkedMap) : LocallyFiniteMap (Fin (2 * (x.1 + 1))) :=
  ofCombinatorialMap x.2.1.rep

/-- 3.2: the root dart. -/
def root (x : MarkedMap) : Fin (2 * (x.1 + 1)) := rootDart x.1

/-- 3.2: the marked dart (the hole). -/
def mark (x : MarkedMap) : Fin (2 * (x.1 + 1)) := x.2.2

/-- 3.2: the underlying finite rooted map. -/
def toRootedMap (x : MarkedMap) : RootedMap := some ⟨x.1, x.2.1⟩

/-- 3.2: the number of vertices. -/
def vertexCount (x : MarkedMap) : ℕ := x.2.1.rep.vertexCount

/-- 3.2: the perimeter of the hole. -/
def perimeter (x : MarkedMap) : ℕ := x.map.faceDegree x.mark

end MarkedMap

instance : MeasurableSpace MarkedMap := ⊤
instance : DiscreteMeasurableSpace MarkedMap := ⟨fun _ ↦ MeasurableSpace.measurableSet_top⟩

/-- 3.2: marked maps form a countable set. -/
instance : Countable MarkedMap := by
  have : ∀ n, Finite (RootedClassOf n) := fun n ↦ by
    have := finite_combinatorialMap (2 * (n + 1))
    unfold RootedClassOf RootedClass
    infer_instance
  unfold MarkedMap
  infer_instance

/-- 3.2: an explored map with root face of perimeter `p₀`: planar, with a simple root face of
degree `p₀` and a simple hole (the face of the mark), all other faces triangles. -/
def IsExplored (p₀ : ℕ) (x : MarkedMap) : Prop :=
  x.2.1.rep.IsPlanar ∧ x.map.IsTriangulationWithHole x.root x.mark p₀ x.perimeter

/-- 3.2: explored maps. -/
def ExploredMap (p₀ : ℕ) : Type := {x : MarkedMap // IsExplored p₀ x}

instance (p₀ : ℕ) : MeasurableSpace (ExploredMap p₀) := Subtype.instMeasurableSpace
instance (p₀ : ℕ) : MeasurableSingletonClass (ExploredMap p₀) := by
  unfold ExploredMap; infer_instance
instance (p₀ : ℕ) : Countable (ExploredMap p₀) := by
  unfold ExploredMap; infer_instance

/-- 3.2: the initial explored map: the `p₀`-cycle, with no triangle, marked opposite the root. -/
def IsInitial {p₀ : ℕ} (e : ExploredMap p₀) : Prop :=
  e.1.vertexCount = p₀ ∧ e.1.perimeter = p₀ ∧ e.1.mark = e.1.map.α e.1.root

/-- 3.2: exactly one explored map is initial, for `p₀ ≥ 1`. -/
theorem existsUnique_isInitial {p₀ : ℕ} (hp₀ : 1 ≤ p₀) : ∃! e : ExploredMap p₀, IsInitial e :=
  sorry

/-- 3.2: infinite triangulations of the `p₀`-gon: planar local maps realized by an infinite locally
finite triangulation of the `p₀`-gon. -/
def LocalMap.IsInfiniteTriangulation (p₀ : ℕ) (T : LocalMap) : Prop :=
  T.IsPlanar ∧ ∃ (D : Type) (M : LocallyFiniteMap D) (ρ : D),
    IsRealization M ρ T ∧ Infinite D ∧ M.IsTriangulationOfPolygon ρ p₀

/-- 3.2: `F` is the filling of `T` in the hole of `t`: some realization of `T` is the gluing of a
realization of `F` (rooted at its boundary dart `r'`, a simple boundary of the hole's perimeter)
into the hole of `t`, root to root. -/
def IsFilling {p₀ : ℕ} (t : ExploredMap p₀) (T F : LocalMap) : Prop :=
  ∃ (D : Type) (G : LocallyFiniteMap D) (ρ : D) (E : Type) (Fm : LocallyFiniteMap E) (r' : E)
    (iM : t.1.map.offFace t.1.mark → D) (iF : Fm.offFace r' → D),
    IsRealization G ρ T ∧ IsRealization Fm r' F ∧ IsGluing t.1.map t.1.mark Fm r' G iM iF ∧
      ∀ d : t.1.map.offFace t.1.mark, d.1 = t.1.root → iM d = ρ

/-- 3.2: **containment** `t ⊂ T`: `T` has a filling in the hole of `t`. -/
def Contains {p₀ : ℕ} (t : ExploredMap p₀) (T : LocalMap) : Prop := ∃ F, IsFilling t T F

/-- 3.2: the filling is unique (cutting, 3.1). -/
theorem existsUnique_isFilling {p₀ : ℕ} (t : ExploredMap p₀) {T : LocalMap} (hT : Contains t T) :
    ∃! F : LocalMap, IsFilling t T F :=
  sorry

/-- 3.2: the filling of `T` in the hole of `t` (the vertex map if `T` does not contain `t`). -/
def fillingOf {p₀ : ℕ} (t : ExploredMap p₀) (T : LocalMap) : LocalMap := by
  classical
  exact if h : Contains t T then h.choose else LocalMap.vertexMap

/-- 3.2: containment is a measurable event: a test on the ball of a fixed radius. -/
theorem measurableSet_contains {p₀ : ℕ} (t : ExploredMap p₀) :
    MeasurableSet {T : LocalMap | Contains t T} :=
  sorry

/-- 3.2: the filling is a measurable function of the map (so that `Measure.map` along it is not a
junk value). -/
theorem measurable_fillingOf {p₀ : ℕ} (t : ExploredMap p₀) : Measurable (fillingOf t) :=
  sorry

/-- 3.2: **fillings of one-ended maps**: if `T` contains `e`, then `T` is a one-ended infinite
triangulation of the `p₀`-gon iff its filling is a one-ended infinite triangulation of the
perimeter of `e`. -/
theorem Contains.isInfiniteTriangulation_and_isOneEnded_iff {p₀ : ℕ} {e : ExploredMap p₀}
    {T : LocalMap} (h : Contains e T) :
    (T.IsInfiniteTriangulation p₀ ∧ T.IsOneEnded) ↔
      ((fillingOf e T).IsInfiniteTriangulation e.1.perimeter ∧ (fillingOf e T).IsOneEnded) :=
  sorry

/-- 3.2: **gluing counts**: for an explored map `t` with `m` vertices and hole perimeter `p`, the
triangulations of the `p₀`-gon with `n + m - p₀` inner vertices containing `t` are as many as the
triangulations of the `p`-gon with `n` inner vertices. -/
theorem ncard_contains {p₀ : ℕ} (hp₀ : 1 ≤ p₀) (t : ExploredMap p₀) (n : ℕ) :
    {b ∈ diskSet (n + t.1.vertexCount - p₀) p₀ | Contains t (LocalMap.ofRootedMap b)}.ncard =
      triangulationCount n t.1.perimeter :=
  sorry

/-- 3.3: an elementary step: the face `T₀` across the root edge is a triangle, distinct from the
root face and from the hole, one of its two other sides (`a = φ (α r)`, `b = φ a`) borders the
hole, and every edge of the hole is an edge of the root face or of `T₀`. (The initial cycle is
excluded: there the face across the root is the hole.) It fixes the shape of a step only together
with `IsExplored`, as in `IsPeelingStep`. -/
def IsElementary (x : MarkedMap) : Prop :=
  let φ := x.map.facePerm
  let a := φ (x.map.α x.root)
  let b := φ a
  x.map.faceDegree (x.map.α x.root) = 3 ∧ ¬ φ.SameCycle x.root (x.map.α x.root) ∧
    ¬ φ.SameCycle x.mark (x.map.α x.root) ∧
    (φ.SameCycle x.mark (x.map.α a) ∨ φ.SameCycle x.mark (x.map.α b)) ∧
    ∀ d, φ.SameCycle x.mark d →
      φ.SameCycle x.root (x.map.α d) ∨ φ.SameCycle (x.map.α x.root) (x.map.α d)

/-- 3.3: the canonical mark of an elementary step: with `a = φ (α r)` and `b = φ a` the other darts
of `T₀`, the mark is `α a` if this dart lies in the hole, and `α b` otherwise. -/
def IsCanonicalStepMark (x : MarkedMap) : Prop :=
  let a := x.map.facePerm (x.map.α x.root)
  let b := x.map.facePerm a
  (x.map.facePerm.SameCycle x.mark (x.map.α a) → x.mark = x.map.α a) ∧
    (¬ x.map.facePerm.SameCycle x.mark (x.map.α a) → x.mark = x.map.α b)

/-- 3.3: **one peeling step** at the hole dart `φ^i η` of `e`: `e'` is `e` with an elementary step
`τ` glued into its hole, and carries the image of `τ`'s canonical mark. -/
def IsPeelingStep {p₀ : ℕ} (e : ExploredMap p₀) (i : ℕ) (e' : ExploredMap p₀) : Prop :=
  ∃ τ : MarkedMap, IsExplored e.1.perimeter τ ∧ IsElementary τ ∧ IsCanonicalStepMark τ ∧
    ∃ (iM : e.1.map.offFace ((e.1.map.facePerm ^ i) e.1.mark) → Fin (2 * (e'.1.1 + 1)))
      (iF : τ.map.offFace τ.root → Fin (2 * (e'.1.1 + 1))),
      IsGluing e.1.map ((e.1.map.facePerm ^ i) e.1.mark) τ.map τ.root e'.1.map iM iF ∧
        (∀ d, d.1 = e.1.root → iM d = e'.1.root) ∧ ∀ x, x.1 = τ.mark → iF x = e'.1.mark

/-- 3.3: **in a one-ended infinite triangulation, each peeling step is determined**: an explored map
contained in `T` has exactly one successor at each hole dart contained in `T` (a new third vertex
leaves no pocket; otherwise the pocket is the finite side). -/
theorem existsUnique_peelingStep {p₀ : ℕ} (T : LocalMap) (hT : T.IsInfiniteTriangulation p₀)
    (hT' : T.IsOneEnded) (e : ExploredMap p₀) (he : Contains e T) (i : ℕ) :
    ∃! e' : ExploredMap p₀, IsPeelingStep e i e' ∧ Contains e' T :=
  sorry

/-- 3.3: a fixed injective enumeration of explored maps, used to make `exploreStep` a first
candidate (hence measurable in `T`). -/
def exploredCode (p₀ : ℕ) : ExploredMap p₀ → ℕ :=
  Classical.choose (Countable.exists_injective_nat (ExploredMap p₀))

/-- 3.3: one step of the exploration of a map `T` by the rule `A`: among the peeling steps of `e` at
`A e` contained in `T`, the one with the least code (`e` itself if there is none). In a one-ended
infinite triangulation containing `e` there is exactly one candidate. -/
def exploreStep {p₀ : ℕ} (A : ExploredMap p₀ → ℕ) (T : LocalMap) (e : ExploredMap p₀) :
    ExploredMap p₀ := by
  classical
  exact if h : ∃ k e', IsPeelingStep e (A e) e' ∧ Contains e' T ∧ exploredCode p₀ e' = k then
    (Nat.find_spec h).choose else e

/-- 3.3: the exploration of `T` by `A`, from `e₀`. -/
def exploration {p₀ : ℕ} (A : ExploredMap p₀ → ℕ) (e₀ : ExploredMap p₀) (T : LocalMap) :
    ℕ → ExploredMap p₀
  | 0 => e₀
  | n + 1 => exploreStep A T (exploration A e₀ T n)

/-! ## Layer 4: the perimeter kernel -/

/-- 4.1: the step law `ν` of the perimeter: `ν(1) = 1/√3`, `ν(-k) = 2 · 12^(-k) Z(k + 1)`. -/
def perimeterStepLaw : Measure ℤ :=
  ENNReal.ofReal (1 / Real.sqrt 3) • Measure.dirac 1 +
    Measure.sum fun k : ℕ ↦
      (2 * (12 : ℝ≥0∞)⁻¹ ^ k * criticalDiskPartition (k + 1)) • Measure.dirac (-(k : ℤ))

/-- 4.1: **`ν` is a centred probability law** (BCK, (12)–(13)); integrability is stated, so that the
Bochner integral is not the junk value `0`. -/
theorem perimeterStepLaw_spec :
    IsProbabilityMeasure perimeterStepLaw ∧ Integrable (fun j : ℤ ↦ (j : ℝ)) perimeterStepLaw ∧
      ∫ j, (j : ℝ) ∂perimeterStepLaw = 0 :=
  sorry

/-- 4.2: the harmonic function `h(p) = 2p · 4^(-p) · C(2p, p)` (`h(0) = 0`). -/
def harmonicFunction (p : ℕ) : ℝ := 2 * p * (4 : ℝ)⁻¹ ^ p * (Nat.choose (2 * p) p : ℝ)

/-- 4.2: `C_p = √3 · 12^p · h(p)`. -/
theorem markovConstant_eq (p : ℕ) :
    markovConstant p = Real.sqrt 3 * 12 ^ p * harmonicFunction p :=
  sorry

/-- 4.2: **`h` is harmonic** for the `ν`-walk killed on `ℤ_{≤ 0}` (Budzinski, (12) at `λ_c`). -/
theorem harmonicFunction_harmonic {p : ℕ} (hp : 1 ≤ p) :
    ∑' q : ℕ, perimeterStepLaw {(q : ℤ) - p} * ENNReal.ofReal (harmonicFunction q) =
      ENNReal.ofReal (harmonicFunction p) :=
  sorry

/-- 4.3: the perimeter kernel `K(p, q) = ν(q - p) h(q) / h(p)`; `K(0, ·) = δ₀`. -/
def perimeterKernel : Kernel ℕ ℕ :=
  Kernel.ofFunOfCountable fun p ↦
    if p = 0 then Measure.dirac 0 else
      Measure.sum fun q : ℕ ↦
        (perimeterStepLaw {(q : ℤ) - p} *
          ENNReal.ofReal (harmonicFunction q / harmonicFunction p)) • Measure.dirac q

/-- 4.3: `K` is a Markov kernel. A target (it is `harmonicFunction_harmonic`); it is not an
instance, and `perimeterPathLaw` does not use it. -/
theorem perimeterKernel_isMarkovKernel : IsMarkovKernel perimeterKernel :=
  sorry

/-- 4.3: Check: `K(1, 1) = 1 - √3/2` and `K(1, 2) = √3/2`. -/
theorem perimeterKernel_one :
    perimeterKernel 1 {1} = ENNReal.ofReal (1 - Real.sqrt 3 / 2) ∧
      perimeterKernel 1 {2} = ENNReal.ofReal (Real.sqrt 3 / 2) :=
  sorry

/-- 4.3: the law of the perimeter chain started at `p₀`, by Mathlib's trajectory measure, which
needs `K` to be Markov; the zero measure if it is not (`perimeterKernel_isMarkovKernel` excludes
this). -/
def perimeterPathLaw (p₀ : ℕ) : Measure (ℕ → ℕ) := by
  classical
  exact if h : IsMarkovKernel perimeterKernel then
    Kernel.trajMeasure (X := fun _ ↦ ℕ) (Measure.dirac p₀) fun n ↦
      perimeterKernel.comap (fun x ↦ x ⟨n, Finset.mem_Iic.2 le_rfl⟩) (measurable_pi_apply _)
    else 0

/-! ## Layer 5: the infinite triangulations and the UIPT -/

/-- 5.1: the Markov weight `(C_p / C_{p₀}) rc^(m - p₀)` of an explored map with `m` vertices and
hole perimeter `p`. -/
def markovWeight {p₀ : ℕ} (t : ExploredMap p₀) : ℝ≥0∞ :=
  ENNReal.ofReal (markovConstant t.1.perimeter / markovConstant p₀ *
    rc ^ (t.1.vertexCount - p₀))

/-- 5.1: the weight `(C_{p'} / C_p) rc^(m' - m)` of a step from `e` (perimeter `p`, `m` vertices)
to `e'`. -/
def stepWeight {p₀ : ℕ} (e e' : ExploredMap p₀) : ℝ≥0∞ :=
  ENNReal.ofReal (markovConstant e'.1.perimeter / markovConstant e.1.perimeter *
    rc ^ (e'.1.vertexCount - e.1.vertexCount))

/-- 5.1: the peeling kernel of a rule `A` (peel the hole dart `φ^(A e) η`). -/
def peelingKernel (p₀ : ℕ) (A : ExploredMap p₀ → ℕ) : Kernel (ExploredMap p₀) (ExploredMap p₀) :=
  Kernel.ofFunOfCountable fun e ↦ by
    classical
    exact Measure.sum fun e' : ExploredMap p₀ ↦
      (if IsPeelingStep e (A e) e' then stepWeight e e' else 0) • Measure.dirac e'

/-- 5.1: **the peeling kernel is Markov** (Budzinski, (12)), for every `p₀` and every rule (for
`p₀ = 0` there is no explored map). A target; it is not an instance, and `explorationLaw` does not
use it. -/
theorem peelingKernel_isMarkovKernel (p₀ : ℕ) (A : ExploredMap p₀ → ℕ) :
    IsMarkovKernel (peelingKernel p₀ A) :=
  sorry

/-- 5.1: the law of the exploration chain under the rule `A`, from the initial explored map, by
Mathlib's trajectory measure, which needs the kernel to be Markov; the zero measure if it is not
(`peelingKernel_isMarkovKernel` excludes this). -/
def explorationLaw (p₀ : ℕ) (A : ExploredMap p₀ → ℕ) : Measure (ℕ → ExploredMap p₀) := by
  classical
  exact if h : IsMarkovKernel (peelingKernel p₀ A) then
    Kernel.trajMeasure (X := fun _ ↦ ExploredMap p₀)
      (Measure.count.restrict {e | IsInitial e}) fun n ↦
        (peelingKernel p₀ A).comap (fun x ↦ x ⟨n, Finset.mem_Iic.2 le_rfl⟩)
          (measurable_pi_apply _)
    else 0

/-- 5.1: `e` is reached by `A` at time `n`: it ends a path of `n` peeling steps along `A` from the
initial explored map. -/
def IsReached {p₀ : ℕ} (A : ExploredMap p₀ → ℕ) : ℕ → ExploredMap p₀ → Prop
  | 0, e => IsInitial e
  | n + 1, e => ∃ e', IsReached A n e' ∧ IsPeelingStep e' (A e') e

/-- 5.1: **the law of the explored maps**: `P(Eₙ = e)` is the Markov weight of `e` if `e` is reached
at time `n`, and `0` otherwise (replay: a reached map has one history). -/
theorem explorationLaw_eval {p₀ : ℕ} (hp₀ : 1 ≤ p₀) (A : ExploredMap p₀ → ℕ) (n : ℕ)
    (e : ExploredMap p₀) :
    explorationLaw p₀ A {ω | ω n = e} = {e | IsReached A n e}.indicator markovWeight e :=
  sorry

/-- 5.1: a metric rule peels at a hole dart whose initial vertex is closest to the boundary. -/
def IsMetricRule {p₀ : ℕ} (A : ExploredMap p₀ → ℕ) : Prop :=
  ∀ e : ExploredMap p₀, A e < e.1.perimeter ∧ ∀ j < e.1.perimeter,
    e.1.map.boundaryDist e.1.root ((e.1.map.facePerm ^ A e) e.1.mark) ≤
      e.1.map.boundaryDist e.1.root ((e.1.map.facePerm ^ j) e.1.mark)

/-- 5.1: the metric rule with the least index. -/
def metricRule {p₀ : ℕ} (e : ExploredMap p₀) : ℕ := by
  classical
  exact if h : ∃ i, i < e.1.perimeter ∧ ∀ j < e.1.perimeter,
      e.1.map.boundaryDist e.1.root ((e.1.map.facePerm ^ i) e.1.mark) ≤
        e.1.map.boundaryDist e.1.root ((e.1.map.facePerm ^ j) e.1.mark)
    then Nat.find h else 0

/-- 5.1: the eventual ball of radius `r` of a sequence of explored maps (`none` if there is none). -/
def limitBall {p₀ : ℕ} (E : ℕ → ExploredMap p₀) (r : ℕ) : RootedMap := by
  classical
  exact if h : ∃ b, ∀ᶠ n in atTop, (E n).1.toRootedMap.ball r = b then h.choose else none

/-- 5.1: the limit of an exhausting exploration: the local map of the eventual balls (the vertex
map if these are not coherent). -/
def limitMap {p₀ : ℕ} (E : ℕ → ExploredMap p₀) : LocalMap := by
  classical
  exact if h : ∀ r, RootedMap.ball r (limitBall E (r + 1)) = limitBall E r then ⟨limitBall E, h⟩
    else LocalMap.vertexMap

/-- 5.1: `limitMap` is measurable. -/
theorem measurable_limitMap (p₀ : ℕ) : Measurable (limitMap (p₀ := p₀)) :=
  sorry

/-- 5.1: the law of the infinite triangulation of the `p₀`-gon: the image of the metric
exploration. (At the pinned Mathlib, `Measure.map_def`, the image of a nonzero measure along a map
that is not a.e.-measurable is an arbitrary Dirac mass, still a probability measure;
`measurable_limitMap` excludes this.) -/
def infiniteTriangulationLaw (p₀ : ℕ) : Measure LocalMap :=
  (explorationLaw p₀ metricRule).map limitMap

/-- 5.1: **the metric exploration exhausts**: its limit is a.s. a one-ended infinite triangulation
of the `p₀`-gon, and the law is a probability measure. -/
theorem infiniteTriangulationLaw_spec {p₀ : ℕ} (hp₀ : 1 ≤ p₀) :
    IsProbabilityMeasure (infiniteTriangulationLaw p₀) ∧
      ∀ᵐ T ∂infiniteTriangulationLaw p₀, T.IsInfiniteTriangulation p₀ ∧ T.IsOneEnded :=
  sorry

/-- 5.2: hulls of radius `r ≥ 1` (Curien–Le Gall, Def. 1): the root face and the hole are
vertex-disjoint, every hole vertex is at distance `r` from the boundary, each hole edge lies in a
triangle with a vertex at distance `r - 1`; the mark is the least dart of the hole. The first
clause follows from the second when `r ≥ 1`; it is kept to match CLG's Def. 1. -/
def IsHull (r : ℕ) {p₀ : ℕ} (t : ExploredMap p₀) : Prop :=
  let M := t.1.map
  (∀ i j : ℕ, M.vertexOf ((M.facePerm ^ i) t.1.root) ≠ M.vertexOf ((M.facePerm ^ j) t.1.mark)) ∧
    (∀ j : ℕ, M.boundaryDist t.1.root ((M.facePerm ^ j) t.1.mark) = r) ∧
    (∀ j : ℕ, ∃ d, M.facePerm.SameCycle (M.α ((M.facePerm ^ j) t.1.mark)) d ∧
      M.boundaryDist t.1.root d = (r - 1 : ℕ)) ∧
    ∀ d, M.facePerm.SameCycle t.1.mark d → t.1.mark ≤ d

/-- 5.2: **a one-ended infinite triangulation has exactly one hull of each radius** (the stopped
metric exploration). -/
theorem existsUnique_hull {p₀ r : ℕ} (hp₀ : 1 ≤ p₀) (hr : 1 ≤ r) (T : LocalMap)
    (hT : T.IsInfiniteTriangulation p₀) (hT' : T.IsOneEnded) :
    ∃! t : ExploredMap p₀, IsHull r t ∧ Contains t T :=
  sorry

/-- 5.2: **the ball is read on the hull**: `[T]_r = [t]_r` when `t` is a hull of radius `r`
contained in `T`, finite or not. -/
theorem ball_eq_of_contains {p₀ r : ℕ} (hr : 1 ≤ r) {t : ExploredMap p₀} (ht : IsHull r t)
    {T : LocalMap} (hT : Contains t T) : T.ball r = t.1.toRootedMap.ball r :=
  sorry

/-- 5.2: **uniqueness**: a law of one-ended infinite triangulations of the `p₀`-gon with the
Markov weights on hulls is `infiniteTriangulationLaw p₀` (hulls suffice; the hypothesis is weaker
than the Markov property of 5.4). -/
theorem eq_infiniteTriangulationLaw {p₀ : ℕ} (hp₀ : 1 ≤ p₀) (μ : Measure LocalMap)
    [IsProbabilityMeasure μ]
    (hμ : ∀ᵐ T ∂μ, T.IsInfiniteTriangulation p₀ ∧ T.IsOneEnded)
    (h : ∀ (r : ℕ) (t : ExploredMap p₀), 1 ≤ r → IsHull r t →
      μ {T | Contains t T} = markovWeight t) :
    μ = infiniteTriangulationLaw p₀ :=
  sorry

/-- 5.2: every metric rule gives the same law. -/
theorem map_limitMap_explorationLaw {p₀ : ℕ} (hp₀ : 1 ≤ p₀) {A : ExploredMap p₀ → ℕ}
    (hA : IsMetricRule A) :
    (explorationLaw p₀ A).map limitMap = infiniteTriangulationLaw p₀ :=
  sorry

/-- 5.3: the uniform law on triangulations of the `p`-gon with `n` inner vertices, as a measure on
local maps (the zero measure when there is none, as at `(n, p) = (0, 1)`). -/
def uniformDisk (n p : ℕ) : Measure LocalMap :=
  (ProbabilityTheory.uniformOn (diskSet n p)).map LocalMap.ofRootedMap

/-- 5.3: **local limit** (CLG, (21), for hulls): the uniform triangulation of the `p₀`-gon with `n`
inner vertices converges locally to `infiniteTriangulationLaw p₀`. -/
theorem tendsto_uniformDisk {p₀ : ℕ} (hp₀ : 1 ≤ p₀) (r : ℕ) (b : RootedMap) :
    Tendsto (fun n : ℕ ↦ uniformDisk n p₀ {T | T.ball r = b}) atTop
      (𝓝 (infiniteTriangulationLaw p₀ {T | T.ball r = b})) :=
  sorry

/-- 5.4: **the Markov property** (Budzinski, Def. 3; Curien, (7.2)):
`P(t ⊂ T) = (C_p / C_{p₀}) rc^(m - p₀)` for every explored map with `m` vertices and hole `p`. -/
theorem infiniteTriangulationLaw_contains {p₀ : ℕ} (hp₀ : 1 ≤ p₀) (t : ExploredMap p₀) :
    infiniteTriangulationLaw p₀ {T | Contains t T} = markovWeight t :=
  sorry

/-- 5.5: **the spatial Markov property**, for every rule: on the event that the explored map after
`n` steps is `e`, the filling of `e` has law `P(Eₙ = e) · infiniteTriangulationLaw p`, `p` the
perimeter of `e`. Its conditional law depends on `e` only through `p`. -/
theorem infiniteTriangulationLaw_markov {p₀ : ℕ} (hp₀ : 1 ≤ p₀) (A : ExploredMap p₀ → ℕ)
    (e₀ : ExploredMap p₀) (h₀ : IsInitial e₀) (n : ℕ) (e : ExploredMap p₀) :
    ((infiniteTriangulationLaw p₀).restrict {T | exploration A e₀ T n = e}).map (fillingOf e) =
      infiniteTriangulationLaw p₀ {T | exploration A e₀ T n = e} •
        infiniteTriangulationLaw e.1.perimeter :=
  sorry

/-- 5.5: **the perimeter of the hole is the `K`-chain**, for every rule. -/
theorem map_perimeter_exploration {p₀ : ℕ} (hp₀ : 1 ≤ p₀) (A : ExploredMap p₀ → ℕ)
    (e₀ : ExploredMap p₀) (h₀ : IsInitial e₀) :
    (infiniteTriangulationLaw p₀).map (fun T n ↦ (exploration A e₀ T n).1.perimeter) =
      perimeterPathLaw p₀ :=
  sorry

/-- 5.6: the uniform rooted triangulation of the sphere with `N` vertices, on local maps. -/
def uniformSphere (N : ℕ) : Measure LocalMap :=
  (ProbabilityTheory.uniformOn (sphereSet N)).map LocalMap.ofRootedMap

/-- 5.6: `μ` is a UIPT: a probability measure whose ball laws are the limits of those of
`uniformSphere N`. -/
def IsUIPT (μ : Measure LocalMap) : Prop :=
  IsProbabilityMeasure μ ∧ ∀ (r : ℕ) (b : RootedMap),
    Tendsto (fun N : ℕ ↦ uniformSphere N {T | T.ball r = b}) atTop (𝓝 (μ {T | T.ball r = b}))

/-- 5.6: the type I UIPT: the pullback of the infinite triangulation of the `1`-gon by the root
surgery. -/
def uipt : Measure LocalMap := (infiniteTriangulationLaw 1).comap LocalMap.loopInsert

/-- 5.6: **the type I UIPT exists and is unique**, and the root surgery carries it to the infinite
triangulation of the `1`-gon. -/
theorem existsUnique_isUIPT :
    IsUIPT uipt ∧ (∀ μ, IsUIPT μ → μ = uipt) ∧
      uipt.map LocalMap.loopInsert = infiniteTriangulationLaw 1 :=
  sorry

/-- 5.6: the UIPT is a probability measure carried by one-ended infinite planar triangulations
(every face of degree `3`). The first clause keeps the almost-sure clause from holding for the zero
measure. -/
theorem uipt_ae :
    IsProbabilityMeasure uipt ∧
      ∀ᵐ T ∂uipt, T.IsOneEnded ∧ T.IsPlanar ∧ ∃ (D : Type) (M : LocallyFiniteMap D) (ρ : D),
        IsRealization M ρ T ∧ Infinite D ∧ ∀ d, M.faceDegree d = 3 :=
  sorry

end TauCetiRoadmap.UniformInfinitePlanarTriangulation
