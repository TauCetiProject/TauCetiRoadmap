import Mathlib
import TauCeti.Analysis.InnerProductSpace.Covector
import TauCeti.Analysis.MvPolynomial.PolynomialSpace
import TauCeti.Analysis.Normed.Module.Alternating.Wedge.Specializations
import TauCeti.Analysis.Sobolev.LipschitzDomain.Basic
import TauCeti.Geometry.Convex.FullSimplex
import TauCeti.NumericalAnalysis.FiniteElement.Mesh
import TauCeti.NumericalAnalysis.Galerkin.CochainProjection

/-!
# Finite element exterior calculus: suggested Lean interfaces

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The local formulas specify the orientation and normalization used by the assembled complex.
Theorems with `sorry` are proposed targets. The graph test identifies the intended weak operator
independently of how the pinned library bundles its domain.
-/

namespace TauCetiRoadmap.FiniteElementExteriorCalculus
open TauCeti

/-- §1.1. Forms whose evaluations on every constant tuple belong to the scalar space P. -/
noncomputable def formsWithCoeffs (E : Type*) [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (k : ℕ)
    (P : Submodule ℝ (E → ℝ)) : Submodule ℝ (E → Covector E k) :=
  ⨅ v : Fin k → E, P.comap
    ({ toFun := fun u x => Covector.coefficientCLM v (u x)
       map_add' := by intros; funext x; simp
       map_smul' := by intros; funext x; simp } : (E → Covector E k) →ₗ[ℝ] (E → ℝ))

/-- §4.2. A commuting projection makes every ambient boundary in T a boundary from S. -/
theorem map_eq_range_inf {V U : Type*}
    [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup U] [NormedSpace ℝ U]
    (d : V →L[ℝ] U) (S : Submodule ℝ V) (T : Submodule ℝ U)
    (P : V →L[ℝ] V) (Q : U →L[ℝ] U)
    (hP : LinearMap.IsProj S P) (hQ : LinearMap.IsProj T Q)
    (comm : ∀ v, d (P v) = Q (d v)) :
    S.map d.toLinearMap = LinearMap.range d.toLinearMap ⊓ T := by
  apply le_antisymm
  · rintro _ ⟨v, hv, rfl⟩
    refine ⟨⟨v, rfl⟩, ?_⟩
    have h := hQ.map_mem (d v)
    rw [← comm, hP.map_id v hv] at h
    exact h
  · rintro w ⟨⟨v, hv⟩, hw⟩
    change d v = w at hv
    exact ⟨P v, hP.map_mem v, (comm v).trans (by rw [hv, hQ.map_id w hw])⟩

noncomputable section

/-- The oriented coordinate model for cells of dimension n. -/
abbrev Eucl (n : ℕ) := EuclideanSpace ℝ (Fin n)

/-- A pointwise k-form in n coordinates, before imposing regularity. -/
abbrev Form (n k : ℕ) := Eucl n → Covector (Eucl n) k

/-- §1.1. Realize the scalar coefficient condition using the library polynomial space. -/
def fullSpace (n k r : ℕ) : Submodule ℝ (Form n k) :=
  formsWithCoeffs (Eucl n) k (TauCeti.polynomialsDegLE (Fin n) r)

/-- §1.2. Insert in the first slot. The source index rules out natural subtraction at zero. -/
def koszul {n k : ℕ} (a : Eucl n) (u : Form n (k + 1)) : Form n k :=
  fun x => Covector.toCovector ((u x).ofCovector.curryLeft (x - a))

/-- §1.2. Span expresses the image before bundling contraction as a linear map. -/
def trimmedSpace (n k : ℕ) : ℕ → Submodule ℝ (Form n k)
  | 0 => ⊥
  | r + 1 => fullSpace n k r ⊔
      Submodule.span ℝ ((koszul (k := k) (0 : Eucl n)) ''
        (fullSpace n (k + 1) r : Set (Form n (k + 1))))

/-- §1.3. The parameter `x` belongs to the intrinsic face coordinates. -/
def faceTrace {n m k : ℕ} (b : Eucl n) (B : Eucl m →L[ℝ] Eucl n)
    (u : Form n k) : Form m k :=
  fun x => Covector.toCovector ((u (B x + b)).ofCovector.compContinuousLinearMap B)

/-- The two polynomial families available at a given source index. -/
inductive Family where
  | full
  | trimmed
  deriving DecidableEq

/-- §1.3. A trimmed target has positive order by construction. -/
inductive Order where
  | full (r : ℕ)
  | trimmed (rMinusOne : ℕ)
  deriving DecidableEq

/-- Index of either possible source of the arrow with the specified target. -/
def Order.sourceIndex : Order → ℕ
  | .full t => t + 1
  | .trimmed t => t + 1

/-- §1.3. Four adjacent pairings. Canonicalize scalars to the full family. -/
def preceding (k : ℕ) (source : Family) (target : Order) : Order :=
  match k, source with
  | 0, _ => .full target.sourceIndex
  | _ + 1, .full => .full target.sourceIndex
  | _ + 1, .trimmed => .trimmed (target.sourceIndex - 1)

/-- §2.1. Signed test order, checked before any conversion to natural numbers.
The terminal constant top form uses its separate cell integral. -/
def testOrder (source : Family) (r k m : ℕ) : ℤ :=
  match source with
  | .full => (r : ℤ) + k - m
  | .trimmed => (r : ℤ) + k - m - 1

/-- For a full trial use trimmed tests. For a trimmed trial use full tests. -/
def momentTests (source : Family) (r k m : ℕ) : Submodule ℝ (Form m (m - k)) :=
  if k ≤ m then
    let t := testOrder source r k m
    match source with
    | .full => trimmedSpace m (m - k) t.toNat
    | .trimmed => if t < 0 then ⊥ else fullSpace m (m - k) t.toNat
  else ⊥

open MeasureTheory

/-- Standard positively oriented frame in intrinsic coordinates. -/
def frame (m : ℕ) (i : Fin m) : Eucl m := EuclideanSpace.single i 1

/-- The ordered vertices determine the map from the full reference simplex.
The derivative is constant, so evaluate it at zero. -/
def faceLinear {n m : ℕ} (p : Fin (m + 1) → Eucl n) : Eucl m →L[ℝ] Eucl n :=
  fderiv ℝ (fun x : Eucl m => ∑ i : Fin m, x i • (p i.succ - p 0)) 0

/-- §2.1. Pull back the trial form first and wedge the intrinsic test on its right.
The degree equality reindexes the ordered frame without changing orientation. -/
def faceMoment {n m k l : ℕ} (p : Fin (m + 1) → Eucl n)
    (h : k + l = m) (u : Form n k) (q : Form m l) : ℝ :=
  ∫ x in TauCeti.fullSimplex m,
    ContinuousAlternatingMap.wedge
      ((faceTrace (p 0) (faceLinear p) u x).ofCovector) (q x).ofCovector
      (frame m ∘ Fin.cast h)

/-- The test-order convention is separate from the special integral for constant top forms. -/
def polynomialMoment {n m k : ℕ} (p : Fin (m + 1) → Eucl n)
    (h : k ≤ m) (source : Family) (r : ℕ) (u : Form n k)
    (q : momentTests source r k m) : ℝ :=
  faceMoment (k := k) (l := m - k) p (by omega) u q.val

/-- §3.1. U is the product of the cell spaces. Both traces use the same face order. -/
def assembled {U : Type*} [AddCommGroup U] [Module ℝ U]
    {ι : Type*} {F : ι → Type*} [∀ i, AddCommGroup (F i)] [∀ i, Module ℝ (F i)]
    (left right : ∀ i, U →ₗ[ℝ] F i) : Submodule ℝ U :=
  ⨅ i, LinearMap.ker (left i - right i)

/-- §3.4. A component of R. For a piecewise form take its polynomial from any
containing cell. Trace compatibility makes the choice immaterial. -/
def reduceToCochain {n k : ℕ} (p : Fin (k + 1) → Eucl n) (u : Form n k) : ℝ :=
  ∫ x in TauCeti.fullSimplex k,
    (faceTrace (p 0) (faceLinear p) u x).ofCovector (frame k)

/-- §3.4. On a cell with ordered affine basis b, f selects an ordered face.
Row i of each minor uses the i-th surviving barycentric differential. -/
def whitneyValue {n k : ℕ} (b : AffineBasis (Fin (n + 1)) ℝ (Eucl n))
    (f : Fin (k + 1) ↪ Fin (n + 1)) (x : Eucl n) (v : Fin k → Eucl n) : ℝ :=
  (Nat.factorial k : ℝ) * ∑ j : Fin (k + 1),
    (-1 : ℝ) ^ j.val * b.coord (f j) x *
      Matrix.det (Matrix.of fun i l : Fin k =>
        b.coord (f (j.succAbove i)) (v l) - b.coord (f (j.succAbove i)) 0)

/-- Package the normalized value formula in the lowest-order trimmed space. -/
theorem exists_whitney {n k : ℕ} (b : AffineBasis (Fin (n + 1)) ℝ (Eucl n))
    (f : Fin (k + 1) ↪ Fin (n + 1)) :
    ∃ w : trimmedSpace n k 1, ∀ x v, (w.val x).ofCovector v = whitneyValue b f x v := by
  sorry

/-- The normalized local Whitney form of the ordered face f. -/
def whitney {n k : ℕ} (b : AffineBasis (Fin (n + 1)) ℝ (Eucl n))
    (f : Fin (k + 1) ↪ Fin (n + 1)) : trimmedSpace n k 1 :=
  Classical.choose (exists_whitney b f)

/-- Unit integral for the same order, zero on any face with a different vertex set. -/
theorem reduce_whitney {n k : ℕ} (b : AffineBasis (Fin (n + 1)) ℝ (Eucl n))
    (f g : Fin (k + 1) ↪ Fin (n + 1)) :
    reduceToCochain (fun i => b (f i)) (whitney b f).val = 1 ∧
    (Set.range f ≠ Set.range g →
      reduceToCochain (fun i => b (g i)) (whitney b f).val = 0) := by
  sorry

/-- §5.3. The conclusion for one load. E and F have graph norms. On harmonic
differences the graph norm equals the ambient norm. The third infimum uses Y. -/
def mixedErrorBound {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (X : Submodule ℝ E) (Y : Submodule ℝ F)
    (C μ : ℝ) (σ σh : E) (u uh p ph boundaryPart : F) : Prop :=
  ‖σ - σh‖ + ‖u - uh‖ + ‖p - ph‖ ≤ C *
    (Metric.infDist σ (X : Set E) + Metric.infDist u (Y : Set F) +
     Metric.infDist p (Y : Set F) + μ * Metric.infDist boundaryPart (Y : Set F))

open scoped InnerProductSpace

section Mixed
variable {E F D : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]

/-- The three variational equations in graph coordinates. The load is the same
functional on F in both solves. This records the equations without bundling a second
copy of the mixed bilinear form. -/
def solvesMixed (a : E →L[ℝ] F) (b : F →L[ℝ] D) (X : Submodule ℝ E)
    (Y H : Submodule ℝ F) (load : F →L[ℝ] ℝ) (σ : E) (u p : F) : Prop :=
  σ ∈ X ∧ u ∈ Y ∧ p ∈ H ∧
  (∀ τ ∈ X, ⟪σ, τ⟫_ℝ - ⟪a σ, a τ⟫_ℝ - ⟪a τ, u⟫_ℝ = 0) ∧
  (∀ v ∈ Y, ⟪a σ, v⟫_ℝ + ⟪b u, b v⟫_ℝ + ⟪p, v⟫_ℝ = load v) ∧
  ∀ q ∈ H, ⟪u, q⟫_ℝ = 0

/-- A sufficient constant in §5.3. In the maximum norm the seven terms of
the mixed form give a continuity bound of 7. Discrete stability costs D and
the sum norm costs a factor of 3. Thus a comparison triple contributes at
most 1 + 21 D times its sum error, and the residual costs at most 3 D.
The factor 1 + M covers both harmonic comparison and boundary approximation. -/
def mixedErrorConstant (c M : ℝ) : ℝ :=
  let D := 3 * (1 + (c * M) ^ 2) + 1
  (1 + M) * (1 + 21 * D)

/-- §5.3. Uniform quasi-optimality. The harmonic defect μ can be any majorant
of the norm on continuous harmonics. The last two conditions identify the
orthogonal boundary component. The prefactor depends only on c and M. -/
theorem mixed_quasiOptimal (c M : ℝ) (hc : 1 ≤ c) (hM : 1 ≤ M) :
    ∀ (a : E →L[ℝ] F) (b : F →L[ℝ] D),
      (∀ x, b (a x) = 0) → ‖a‖ ≤ 1 → ‖b‖ ≤ 1 →
      (∀ x ∈ (LinearMap.ker a.toLinearMap)ᗮ, ‖x‖ ≤ c * ‖a x‖) →
      (∀ y ∈ (LinearMap.ker b.toLinearMap)ᗮ, ‖y‖ ≤ c * ‖b y‖) →
      ∀ (X : Submodule ℝ E) (Y : Submodule ℝ F),
      FiniteDimensional ℝ X → FiniteDimensional ℝ Y → X.map a.toLinearMap ≤ Y →
      ∀ (P : E →L[ℝ] E) (Q : F →L[ℝ] F) (R : D →L[ℝ] D),
      LinearMap.IsProj X P → LinearMap.IsProj Y Q →
      ‖P‖ ≤ M → ‖Q‖ ≤ M → ‖R‖ ≤ M →
      (∀ x, a (P x) = Q (a x)) → (∀ y, b (Q y) = R (b y)) →
      let B := LinearMap.range a.toLinearMap
      let Z := LinearMap.ker b.toLinearMap
      let H := Z ⊓ Bᗮ
      let Hh := (Z ⊓ Y) ⊓ (X.map a.toLinearMap)ᗮ
      ∀ μ : ℝ, 0 ≤ μ → (∀ z ∈ H, ‖z - Q z‖ ≤ μ * ‖z‖) →
      ∀ (load : F →L[ℝ] ℝ) (σ σh : E) (u uh p ph w : F),
      solvesMixed a b ⊤ ⊤ H load σ u p → solvesMixed a b X Y Hh load σh uh ph →
      w ∈ B → u - w ∈ Bᗮ →
      mixedErrorBound X Y (mixedErrorConstant c M) μ σ σh u uh p ph w := by
  sorry

end Mixed

/-- §6.4. G k is the graph of the weak differential. S j k is the assembled value
space for mesh j. Extend the sequence by zero past the top degree. A single family
of projections witnesses all adjacent squares, including on graded meshes. -/
def hasUniformCochainProjections {W : ℕ → Type*}
    [∀ k, NormedAddCommGroup (W k)] [∀ k, NormedSpace ℝ (W k)]
    (G : ∀ k, Submodule ℝ (W k × W (k + 1)))
    (S : ℕ → ∀ k, Submodule ℝ (W k)) (C : ℝ) : Prop :=
  ∀ j : ℕ, ∃ P : ∀ k, W k →L[ℝ] W k,
    (∀ k, LinearMap.IsProj (S j k) (P k) ∧ ‖P k‖ ≤ C) ∧
    ∀ k (x : W k) (y : W (k + 1)), (x, y) ∈ G k → (P k x, P (k + 1) y) ∈ G k

/-- §7.1. For a subcomplex in a common ambient space, inclusion is injective on
cohomology exactly when discrete cycles that bound already bound discretely.
Surjectivity asks for a discrete cycle in every continuous class. -/
def inclusionIsoCriterion {V : Type*} [AddCommGroup V] [Module ℝ V]
    (B Z Bh Zh : Submodule ℝ V) : Prop :=
  B ⊓ Zh = Bh ∧ Z = B ⊔ Zh

section DeRham
variable {n : ℕ}

/-- Square-integrable k-forms with the ambient L² inner product. -/
abbrev Ambient (Ω : Set (Eucl n)) (k : ℕ) : Type :=
  MeasureTheory.Lp (Covector (Eucl n) k) 2 (volume.restrict Ω)

/-- One subspace of value-derivative pairs per form degree. -/
abbrev Graphs (Ω : Set (Eucl n)) :=
  ∀ k : ℕ, Submodule ℝ (Ambient Ω k × Ambient Ω (k + 1))

/-- Graded value subspaces of the ambient L² spaces. -/
abbrev Spaces (Ω : Set (Eucl n)) :=
  ∀ k : ℕ, Submodule ℝ (Ambient Ω k)

/-- Membership test for the maximal weak differential. The graph of the operator
from the Sobolev forms library is to be identified by this formula. -/
def weakPair (Ω : Set (Eucl n)) (k : ℕ) (u : Ambient Ω k) (v : Ambient Ω (k + 1)) : Prop :=
  if hk : k < n then
    ∀ φ : Form n (n - (k + 1)), (∀ r : ℕ, ContDiff ℝ r φ) →
      HasCompactSupport φ → tsupport φ ⊆ Ω →
      (∫ x in Ω, ContinuousAlternatingMap.wedge (v x).ofCovector (φ x).ofCovector
        (frame n ∘ Fin.cast (by omega))) =
      -(-1 : ℝ) ^ k * (∫ x in Ω, ContinuousAlternatingMap.wedge (u x).ofCovector
        (extDeriv (fun y => (φ y).ofCovector) x) (frame n ∘ Fin.cast (by omega)))
  else v = 0

/-- The pairs in G are exactly the graphs of maximal weak exterior differentiation. -/
def realizesGraph (Ω : Set (Eucl n)) (G : Graphs Ω) : Prop :=
  ∀ k (u : Ambient Ω k) (v : Ambient Ω (k + 1)), (u, v) ∈ G k ↔ weakPair Ω k u v

/-- The top order is full. The predecessor function canonicalizes scalar sources. -/
def compatible (n : ℕ) (o : ℕ → Order) : Prop :=
  (∃ s, o n = .full s) ∧ ∀ k < n, ∃ t, o k = preceding k t (o (k + 1))

/-- Local polynomial forms for an order, decoding the positive trimmed index. -/
def localSpace (n k : ℕ) : Order → Submodule ℝ (Form n k)
  | .full r => fullSpace n k r
  | .trimmed t => trimmedSpace n k (t + 1)

/-- §3.2. The graph-domain condition enforces all tangential matching by gluing.
Here S is the value image in L², with polynomial representatives on the cells. -/
def realizesSpace (Ω : Set (Eucl n)) (G : Graphs Ω) (T : SimplicialMesh n)
    (o : ℕ → Order) (S : Spaces Ω) : Prop :=
  ∀ k (u : Ambient Ω k), u ∈ S k ↔
    if k ≤ n then
      (∃ v, (u, v) ∈ G k) ∧
        ∀ i : Fin T.numCells, ∃ p : localSpace n k (o k),
          ∀ᵐ x ∂volume.restrict (T.cell i).closedInterior, u x = p.val x
    else u = 0

/-- §3.2. Existence of the graph and assembled value spaces used in Layers 6 and 7. -/
theorem exists_realizations [NeZero n] (Ω : Set (Eucl n)) (hopen : IsOpen Ω)
    (hlip : Ω.IsLipschitzDomain (Eucl (n - 1))) :
    ∃ G : Graphs Ω, realizesGraph Ω G ∧
    ∀ (T : SimplicialMesh n) (o : ℕ → Order), (T.domainOpens : Set (Eucl n)) = Ω →
      compatible n o → ∃ S : Spaces Ω, realizesSpace Ω G T o S := by
  sorry

/-- §6.4. One commuting family in all degrees with a common L² bound along the sequence. -/
theorem exists_uniform_projections [NeZero n] (Ω : Set (Eucl n))
    (hne : Ω.Nonempty) (hopen : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hlip : Ω.IsLipschitzDomain (Eucl (n - 1)))
    (o : ℕ → Order) (ho : compatible n o) (σ τ : ℝ) (hτ : 1 ≤ τ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (T : ℕ → SimplicialMesh n),
      (∀ j, ((T j).domainOpens : Set (Eucl n)) = Ω) → TauCeti.IsShapeRegular T σ →
      (n = 1 → ∀ (j : ℕ) (i l : Fin (T j).numCells),
        (((T j).cell i).closedInterior ∩ ((T j).cell l).closedInterior).Nonempty →
        Metric.diam ((T j).cell i).closedInterior ≤ τ * Metric.diam ((T j).cell l).closedInterior) →
      ∀ (G : Graphs Ω) (S : ℕ → Spaces Ω), realizesGraph Ω G →
      (∀ j, realizesSpace Ω G (T j) o (S j)) →
      hasUniformCochainProjections (W := Ambient Ω) G S C := by
  sorry

/-- §7.1. Images of the incoming differential, with zero boundaries in degree zero. -/
def boundaries (Ω : Set (Eucl n)) (G : Graphs Ω) (S : Spaces Ω) :
    (k : ℕ) → Submodule ℝ (Ambient Ω k)
  | 0 => ⊥
  | k + 1 => (G k ⊓ (S k).prod (S (k + 1))).map
      (LinearMap.snd ℝ (Ambient Ω k) (Ambient Ω (k + 1)))

/-- §7.1. Values in S with weak derivative zero. -/
def cycles (Ω : Set (Eucl n)) (G : Graphs Ω) (S : Spaces Ω) : Spaces Ω :=
  fun k => S k ⊓ (G k).comap (LinearMap.inl ℝ (Ambient Ω k) (Ambient Ω (k + 1)))

/-- §7.1. Inclusion induces a cohomology isomorphism already on one mesh. -/
theorem inclusion_iso [NeZero n] (Ω : Set (Eucl n))
    (hne : Ω.Nonempty) (hopen : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hlip : Ω.IsLipschitzDomain (Eucl (n - 1)))
    (T : SimplicialMesh n) (hd : (T.domainOpens : Set (Eucl n)) = Ω)
    (o : ℕ → Order) (ho : compatible n o)
    (G : Graphs Ω) (hg : realizesGraph Ω G)
    (S : Spaces Ω) (hs : realizesSpace Ω G T o S) (k : ℕ) (hk : k ≤ n) :
    inclusionIsoCriterion (boundaries Ω G (fun _ => ⊤) k) (cycles Ω G (fun _ => ⊤) k)
      (boundaries Ω G S k) (cycles Ω G S k) := by
  sorry

open Filter
open scoped Topology

/-- §7.3. Harmonic forms in the value space S, using ambient orthogonality. -/
def harmonics (Ω : Set (Eucl n)) (G : Graphs Ω) (S : Spaces Ω) (k : ℕ) :
    Submodule ℝ (Ambient Ω k) :=
  cycles Ω G S k ⊓ (boundaries Ω G S k)ᗮ

/-- The last two equations of §5.1 with prescribed flux derivative ds.
For the continuous problem S is the whole ambient family. At degree zero ds is zero. -/
def SolvesField {Ω : Set (Eucl n)} (G : Graphs Ω) (S : Spaces Ω) (k : ℕ)
    (f ds u p : Ambient Ω k) (du : Ambient Ω (k + 1)) : Prop :=
  u ∈ S k ∧ (u, du) ∈ G k ∧ p ∈ harmonics Ω G S k ∧
  (∀ (v : Ambient Ω k) (dv : Ambient Ω (k + 1)), v ∈ S k → (v, dv) ∈ G k →
    ⟪ds, v⟫_ℝ + ⟪du, dv⟫_ℝ + ⟪p, v⟫_ℝ = ⟪f, v⟫_ℝ) ∧
  ∀ q ∈ harmonics Ω G S k, ⟪u, q⟫_ℝ = 0

/-- The three equations of §5.1 at degree k + 1, with flux s in degree k. -/
def SolvesAt {Ω : Set (Eucl n)} (G : Graphs Ω) (S : Spaces Ω) (k : ℕ)
    (f : Ambient Ω (k + 1)) (s : Ambient Ω k) (ds u p : Ambient Ω (k + 1))
    (du : Ambient Ω (k + 1 + 1)) : Prop :=
  s ∈ S k ∧ (s, ds) ∈ G k ∧
  (∀ (t : Ambient Ω k) (dt : Ambient Ω (k + 1)), t ∈ S k → (t, dt) ∈ G k →
    ⟪s, t⟫_ℝ = ⟪dt, u⟫_ℝ) ∧
  SolvesField G S (k + 1) f ds u p du

/-- §7.3. Convergence in both graph norms and in L² for the multiplier, including
the top degree. The sum of the value and derivative norms gives an equivalent graph norm. -/
theorem mixed_convergence [NeZero n] (Ω : Set (Eucl n))
    (hne : Ω.Nonempty) (hopen : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hlip : Ω.IsLipschitzDomain (Eucl (n - 1)))
    (o : ℕ → Order) (ho : compatible n o) (σ τ : ℝ) (hτ : 1 ≤ τ)
    (T : ℕ → SimplicialMesh n) (hd : ∀ j, ((T j).domainOpens : Set (Eucl n)) = Ω)
    (hshape : TauCeti.IsShapeRegular T σ)
    (hadj : n = 1 → ∀ (j : ℕ) (i l : Fin (T j).numCells),
      (((T j).cell i).closedInterior ∩ ((T j).cell l).closedInterior).Nonempty →
      Metric.diam ((T j).cell i).closedInterior ≤ τ * Metric.diam ((T j).cell l).closedInterior)
    (hsize : Tendsto (fun j => (T j).meshSize) atTop (𝓝 0))
    (G : Graphs Ω) (S : ℕ → Spaces Ω) (hg : realizesGraph Ω G)
    (hs : ∀ j, realizesSpace Ω G (T j) o (S j))
    (k : ℕ) (hk : k + 1 ≤ n) (f : Ambient Ω (k + 1))
    (s : Ambient Ω k) (ds u p : Ambient Ω (k + 1)) (du : Ambient Ω (k + 1 + 1))
    (sh : ℕ → Ambient Ω k) (dsh uh ph : ℕ → Ambient Ω (k + 1))
    (duh : ℕ → Ambient Ω (k + 1 + 1))
    (hc : SolvesAt G (fun _ => ⊤) k f s ds u p du)
    (hh : ∀ j, SolvesAt G (S j) k f (sh j) (dsh j) (uh j) (ph j) (duh j)) :
    Tendsto (fun j => ‖s - sh j‖ + ‖ds - dsh j‖ + ‖u - uh j‖ + ‖du - duh j‖ + ‖p - ph j‖)
      atTop (𝓝 0) := by
  sorry

/-- §7.3. In degree zero there is no incoming variable or flux equation. -/
theorem mixed_convergence_zero [NeZero n] (Ω : Set (Eucl n))
    (hne : Ω.Nonempty) (hopen : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hlip : Ω.IsLipschitzDomain (Eucl (n - 1)))
    (o : ℕ → Order) (ho : compatible n o) (σ τ : ℝ) (hτ : 1 ≤ τ)
    (T : ℕ → SimplicialMesh n) (hd : ∀ j, ((T j).domainOpens : Set (Eucl n)) = Ω)
    (hshape : TauCeti.IsShapeRegular T σ)
    (hadj : n = 1 → ∀ (j : ℕ) (i l : Fin (T j).numCells),
      (((T j).cell i).closedInterior ∩ ((T j).cell l).closedInterior).Nonempty →
      Metric.diam ((T j).cell i).closedInterior ≤ τ * Metric.diam ((T j).cell l).closedInterior)
    (hsize : Tendsto (fun j => (T j).meshSize) atTop (𝓝 0))
    (G : Graphs Ω) (S : ℕ → Spaces Ω) (hg : realizesGraph Ω G)
    (hs : ∀ j, realizesSpace Ω G (T j) o (S j))
    (f u p : Ambient Ω 0) (du : Ambient Ω 1)
    (uh ph : ℕ → Ambient Ω 0) (duh : ℕ → Ambient Ω 1)
    (hc : SolvesField G (fun _ => ⊤) 0 f 0 u p du)
    (hh : ∀ j, SolvesField G (S j) 0 f 0 (uh j) (ph j) (duh j)) :
    Tendsto (fun j => ‖u - uh j‖ + ‖du - duh j‖ + ‖p - ph j‖) atTop (𝓝 0) := by
  sorry

end DeRham

end
end TauCetiRoadmap.FiniteElementExteriorCalculus
