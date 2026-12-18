import Mathlib
import TauCeti.RepresentationTheory.Continuous.Unitary.Basic
import TauCeti.Geometry.Manifold.Riemannian.Gradient.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.FiniteVolume

/-!
# Homogeneous dynamics on hyperbolic manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. Section numbers in docstrings are those
of the README.

Headline theorems not statable at the pins:
- the decay of matrix coefficients (README Layers 3 and 5: the spherical gap and the bound
  `C(1 + |t|) e^{−(ρ−σ₀)|t|} S(v) S(w)` for `n = 2, 3`): they need `SO₀(n, 1)` as a Lie group
  (README §1.1), its Lie algebra and the derived representations, which the pins do not provide
  for this group;
- the counts of README Layer 7 (geodesic segments joining two small sets of frames, orthogeodesics
  between short arcs, connections between closed geodesics with their feet and complex lengths)
  and Margulis's count of closed geodesics with holonomy (README §7.7): Tau Ceti has the geodesic
  curves of a Riemannian manifold (`TauCeti.Manifold.IsGeodesicCurve`), but not the closed
  geodesics up to reparametrization, the unit normal bundles of curves or the holonomy and complex
  length of a closed geodesic, which these theorems count and measure; each would need a long ad
  hoc encoding.

Local copies. `lorentz`, `hyperboloid`, `basePoint`, `hyperbolicDist`, `lorentzGroup`,
`hyperboloidChart`, `hyperbolicMeasure` and `sphereArea` are the definitions of the roadmap
SpecialFunctionsRankOneSymmetricSpaces (its §§2.1–2.2), verbatim.

Conventions (README, Conventions). `G = SO₀(n, 1)` is `lorentzGroup n`, `a_t` the boost in the
`(e₀, e₁)`-plane, `Γ\G` the quotient by the right-coset relation `QuotientGroup.rightRel Γ` with
the right action of `G`, and the frame flow is `x ↦ x a_t`. Invariant measures enter as
hypotheses: the invariant probability of `Γ\G` as any probability `μ` preserved by the right action
(unique for a lattice), and the Haar measures of `K` and `N⁺` as a left-invariant probability on
`K` and a left-`N⁺`-invariant measure on `G` carried by `N⁺` and finite on compact sets.
-/

noncomputable section

namespace TauCetiRoadmap.HomogeneousDynamicsOnHyperbolicManifolds

open Filter Topology Set MeasureTheory
open scoped Real ComplexConjugate ENNReal Matrix

/-! ## Conventions: the hyperboloid and `SO₀(n, 1)` -/

/-- SpecialFunctionsRankOneSymmetricSpaces §2.1. The Lorentz form
`[x, y] = x₀ y₀ − x₁ y₁ − ⋯ − xₙ yₙ`. -/
def lorentz {n : ℕ} (x y : Fin (n + 1) → ℝ) : ℝ :=
  x 0 * y 0 - ∑ i : Fin n, x i.succ * y i.succ

/-- SpecialFunctionsRankOneSymmetricSpaces §2.1. The hyperboloid model
`ℍⁿ = {x | [x, x] = 1, x₀ > 0}`. -/
def hyperboloid (n : ℕ) : Set (Fin (n + 1) → ℝ) := {x | lorentz x x = 1 ∧ 0 < x 0}

/-- SpecialFunctionsRankOneSymmetricSpaces §2.1. The base point `o = e₀`. -/
def basePoint (n : ℕ) : Fin (n + 1) → ℝ := Pi.single 0 1

/-- SpecialFunctionsRankOneSymmetricSpaces §2.1. The hyperbolic distance
`d(x, y) = arcosh [x, y]`. -/
def hyperbolicDist {n : ℕ} (x y : Fin (n + 1) → ℝ) : ℝ := Real.arcosh (lorentz x y)

/-- SpecialFunctionsRankOneSymmetricSpaces §2.1. The group `SO₀(n, 1)`: the matrices of
determinant one that preserve the Lorentz form and map `ℍⁿ` onto itself. -/
def lorentzGroup (n : ℕ) : Subgroup (Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ) where
  carrier := {g | (∀ x y, lorentz (g.1 *ᵥ x) (g.1 *ᵥ y) = lorentz x y) ∧
    (fun x => g.1 *ᵥ x) '' hyperboloid n = hyperboloid n}
  mul_mem' := by
    rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
    have h : (fun x => (a * b).1 *ᵥ x) = (fun x => a.1 *ᵥ x) ∘ fun x => b.1 *ᵥ x := by
      ext x : 1
      simp [Matrix.mulVec_mulVec]
    refine ⟨fun x y => ?_, ?_⟩
    · simp only [Matrix.SpecialLinearGroup.coe_mul, ← Matrix.mulVec_mulVec, ha, hb]
    · rw [h, Set.image_comp, hb', ha']
  one_mem' := by simp
  inv_mem' := by
    rintro g ⟨hg, hg'⟩
    have hc : ∀ x, g.1 *ᵥ ((g⁻¹).1 *ᵥ x) = x := fun x => by
      rw [Matrix.mulVec_mulVec, ← Matrix.SpecialLinearGroup.coe_mul, mul_inv_cancel,
        Matrix.SpecialLinearGroup.coe_one, Matrix.one_mulVec]
    have hc' : ∀ x, (g⁻¹).1 *ᵥ (g.1 *ᵥ x) = x := fun x => by
      rw [Matrix.mulVec_mulVec, ← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel,
        Matrix.SpecialLinearGroup.coe_one, Matrix.one_mulVec]
    refine ⟨fun x y => ?_, ?_⟩
    · rw [← hg, hc, hc]
    · apply Set.Subset.antisymm
      · rintro _ ⟨x, hx, rfl⟩
        rw [← hg'] at hx
        obtain ⟨z, hz, rfl⟩ := hx
        simpa only [hc'] using hz
      · intro x hx
        refine ⟨g.1 *ᵥ x, ?_, hc' x⟩
        rw [← hg']
        exact Set.mem_image_of_mem _ hx

/-- SpecialFunctionsRankOneSymmetricSpaces §2.2. The chart `y ↦ (√(1 + |y|²), y)` of `ℍⁿ` over
`ℝⁿ`. -/
def hyperboloidChart (n : ℕ) (y : Fin n → ℝ) : Fin (n + 1) → ℝ :=
  Fin.cons (Real.sqrt (1 + ∑ i, y i ^ 2)) y

/-- SpecialFunctionsRankOneSymmetricSpaces §2.2. The Riemannian volume of `ℍⁿ`,
`dy / √(1 + |y|²)` carried by the chart. -/
def hyperbolicMeasure (n : ℕ) : Measure (Fin (n + 1) → ℝ) :=
  ((volume : Measure (Fin n → ℝ)).withDensity fun y =>
    ENNReal.ofReal (Real.sqrt (1 + ∑ i, y i ^ 2))⁻¹).map (hyperboloidChart n)

/-- SpecialFunctionsRankOneSymmetricSpaces §2.2. The area `ω_{n−1} = 2π^{n/2} / Γ(n/2)` of the
unit sphere `S^{n−1}`. -/
def sphereArea (n : ℕ) : ℝ := 2 * π ^ ((n : ℝ) / 2) / Real.Gamma ((n : ℝ) / 2)

/-! ## Layer 1: the group, frames and lattice quotients -/

variable (n : ℕ)

/-- `SO₀(n, 1)` acts on `ℝ^{n+1}` by matrix multiplication; README Conventions. -/
instance : MulAction (lorentzGroup n) (Fin (n + 1) → ℝ) where
  smul g x := (g : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x
  one_smul x := by
    change ((1 : lorentzGroup n) : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x = x
    simp
  mul_smul g h x := by
    change ((g * h : lorentzGroup n) : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x =
      (g : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ
        ((h : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 *ᵥ x)
    simp [Matrix.mulVec_mulVec]

/-- The matrix of the boost `a_t` in the `(e₀, e₁)`-plane; README Conventions. -/
def boostMatrix (t : ℝ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ := fun i j =>
  if (i.val = 0 ∧ j.val = 0) ∨ (i.val = 1 ∧ j.val = 1) then Real.cosh t
  else if (i.val = 0 ∧ j.val = 1) ∨ (i.val = 1 ∧ j.val = 0) then Real.sinh t
  else if i = j then 1 else 0

/-- The boost `a_t ∈ SO₀(n, 1)`, `n ≥ 1`: the element with matrix `boostMatrix n t` (README
Conventions). Its determinant is `cosh² t − sinh² t = 1` (expansion along the first row), it
preserves the Lorentz form, and it maps `ℍⁿ` onto itself, with `a_{−t}` giving the preimages. -/
def boost {n : ℕ} (hn : 1 ≤ n) (t : ℝ) : lorentzGroup n :=
  ⟨⟨boostMatrix n t, by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have h0 : (boostMatrix (m + 1) t).submatrix Fin.succ Fin.succ =
        Matrix.diagonal (Fin.cons (Real.cosh t) fun _ => 1) := by
      ext i j
      refine Fin.cases ?_ (fun k => ?_) i <;> refine Fin.cases ?_ (fun l => ?_) j <;>
        simp [boostMatrix, Matrix.diagonal_apply, Fin.ext_iff]
    have h1 : (boostMatrix (m + 1) t).submatrix Fin.succ (Fin.succAbove 1) =
        Matrix.diagonal (Fin.cons (Real.sinh t) fun _ => 1) := by
      ext i j
      refine Fin.cases ?_ (fun k => ?_) i <;> refine Fin.cases ?_ (fun l => ?_) j <;>
        simp [boostMatrix, Matrix.diagonal_apply, Fin.ext_iff]
    rw [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.sum_univ_succ]
    simp only [Fin.succAbove_zero, Fin.succ_zero_eq_one, h0, h1, Matrix.det_diagonal,
      Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ, Finset.prod_const_one, mul_one]
    simp [boostMatrix, Fin.ext_iff]
    linear_combination Real.cosh_sq_sub_sinh_sq t⟩, by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have hB : ∀ (s : ℝ) (x : Fin (m + 1 + 1) → ℝ),
        (boostMatrix (m + 1) s *ᵥ x) 0 = Real.cosh s * x 0 + Real.sinh s * x 1 ∧
        (boostMatrix (m + 1) s *ᵥ x) 1 = Real.sinh s * x 0 + Real.cosh s * x 1 ∧
        ∀ k : Fin m, (boostMatrix (m + 1) s *ᵥ x) k.succ.succ = x k.succ.succ := by
      intro s x
      refine ⟨?_, ?_, fun k => ?_⟩ <;>
        simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, boostMatrix, Fin.ext_iff,
          -Fin.val_eq_zero_iff]
      simp [Fin.val_inj]
    have hL : ∀ (s : ℝ) (x y : Fin (m + 1 + 1) → ℝ),
        lorentz (boostMatrix (m + 1) s *ᵥ x) (boostMatrix (m + 1) s *ᵥ y) = lorentz x y := by
      intro s x y
      obtain ⟨hx0, hx1, hx2⟩ := hB s x
      obtain ⟨hy0, hy1, hy2⟩ := hB s y
      simp only [lorentz, Fin.sum_univ_succ, Fin.succ_zero_eq_one, hx0, hx1, hy0, hy1, hx2, hy2]
      linear_combination (x 0 * y 0 - x 1 * y 1) * Real.cosh_sq_sub_sinh_sq s
    have hmaps : ∀ (s : ℝ) (x : Fin (m + 1 + 1) → ℝ), x ∈ hyperboloid (m + 1) →
        boostMatrix (m + 1) s *ᵥ x ∈ hyperboloid (m + 1) := by
      rintro s x ⟨hxx, hx0⟩
      refine ⟨(hL s x x).trans hxx, ?_⟩
      rw [(hB s x).1]
      have hq : 1 ≤ x 0 * x 0 - x 1 * x 1 := by
        have hsum : 0 ≤ ∑ k : Fin m, x k.succ.succ * x k.succ.succ :=
          Finset.sum_nonneg fun k _ => mul_self_nonneg _
        simp only [lorentz, Fin.sum_univ_succ, Fin.succ_zero_eq_one] at hxx
        linarith
      have hc := Real.cosh_pos s
      have hid : (Real.cosh s * x 0 + Real.sinh s * x 1) * (Real.cosh s * x 0 - Real.sinh s * x 1) =
          Real.cosh s ^ 2 * (x 0 * x 0 - x 1 * x 1 - 1) + Real.cosh s ^ 2 + x 1 ^ 2 := by
        linear_combination x 1 ^ 2 * Real.cosh_sq_sub_sinh_sq s
      have hPQ : Real.cosh s ^ 2 ≤
          (Real.cosh s * x 0 + Real.sinh s * x 1) * (Real.cosh s * x 0 - Real.sinh s * x 1) := by
        rw [hid]
        nlinarith [mul_nonneg (sq_nonneg (Real.cosh s)) (sub_nonneg.2 hq), sq_nonneg (x 1)]
      nlinarith [mul_pos hc hx0, pow_pos hc 2]
    refine (show (∀ x y, lorentz (boostMatrix (m + 1) t *ᵥ x) (boostMatrix (m + 1) t *ᵥ y) =
        lorentz x y) ∧ (fun x => boostMatrix (m + 1) t *ᵥ x) '' hyperboloid (m + 1) =
        hyperboloid (m + 1) from ⟨hL t, ?_⟩)
    refine Set.Subset.antisymm ?_ fun y hy => ⟨boostMatrix (m + 1) (-t) *ᵥ y, hmaps (-t) y hy, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact hmaps t x hx
    · show boostMatrix (m + 1) t *ᵥ (boostMatrix (m + 1) (-t) *ᵥ y) = y
      refine funext fun i => Fin.cases ?_ (fun j => Fin.cases ?_ (fun k => ?_) j) i
      · rw [(hB t _).1, (hB (-t) y).1, (hB (-t) y).2.1, Real.cosh_neg, Real.sinh_neg]
        linear_combination y 0 * Real.cosh_sq_sub_sinh_sq t
      · rw [Fin.succ_zero_eq_one, (hB t _).2.1, (hB (-t) y).1, (hB (-t) y).2.1, Real.cosh_neg,
          Real.sinh_neg]
        linear_combination y 1 * Real.cosh_sq_sub_sinh_sq t
      · rw [(hB t _).2.2, (hB (-t) y).2.2]⟩

/-- README Conventions. `t ↦ a_t` is a one-parameter subgroup and `d(o, a_t o) = |t|`. -/
theorem boost_add {n : ℕ} (hn : 1 ≤ n) (s t : ℝ) :
    boost hn (s + t) = boost hn s * boost hn t ∧
      hyperbolicDist (basePoint n) (boost hn t • basePoint n) = |t| :=
  sorry

/-- The local distance `δ(h) = Σ_{i,j} |(h − 1)_{ij}|` from the identity; README Conventions.
`δ(g⁻¹ g')` is a left-invariant local distance on `G`. -/
def relDist {n : ℕ} (h : lorentzGroup n) : ℝ :=
  ∑ i, ∑ j, |(h : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 i j -
    (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) i j|

/-- The Borel σ-algebra of `G`, on which the Haar measures of `K` and `N⁺` live. -/
instance : MeasurableSpace (lorentzGroup n) := borel _

instance : BorelSpace (lorentzGroup n) := ⟨rfl⟩

/-- README 2.6. The symmetric subgroup `H_k = SO₀(k, 1) × SO(n − k)`, as a set, in the coordinates
in which `a_t` is normal to it: with `V = span(e₀, e_{n−k+1}, …, e_n)`, so that `ℍⁿ ∩ V` is a
totally geodesic `ℍᵏ` through `o` orthogonal to `e₁`, the `g ∈ G` that are block diagonal for
`V ⊕ V^⊥`, `V^⊥ = span(e₁, …, e_{n−k})`, with determinant one on `V^⊥`. README §2.6 writes it on
`span(e₀, …, e_k)` with the normal boost in the direction `e_{k+1}`; an element of `K` carrying
`e_{k+1}` to `e₁` and `span(e₁, …, e_k)` to `span(e_{n−k+1}, …, e_n)` conjugates one form to the
other. -/
def symmetricSubgroup (n k : ℕ) : Set (lorentzGroup n) :=
  {g | (∀ i j : Fin (n + 1), (1 ≤ i.val ∧ i.val ≤ n - k ↔ 1 ≤ j.val ∧ j.val ≤ n - k) ∨
      (g : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1 i j = 0) ∧
    ((g : Matrix.SpecialLinearGroup (Fin (n + 1)) ℝ).1.submatrix
      (fun i : Fin (n - k) => (⟨i.val + 1, by have := i.isLt; omega⟩ : Fin (n + 1)))
      (fun i : Fin (n - k) => (⟨i.val + 1, by have := i.isLt; omega⟩ : Fin (n + 1)))).det = 1}

variable {n} (Γ : Subgroup (lorentzGroup n))

/-- README Conventions and §1.5. `Γ` is a lattice: discrete, with a fundamental domain of finite
hyperbolic volume for its action on `ℍⁿ`. README §1.5 proves this equivalent to the existence of
an invariant probability on `G ⧸ Γ`, the convention of ProbabilisticAndMetricNumberTheory §4.9a. -/
def IsLattice : Prop :=
  DiscreteTopology Γ ∧ ∃ D : Set (Fin (n + 1) → ℝ),
    IsFundamentalDomain Γ D (hyperbolicMeasure n) ∧ hyperbolicMeasure n D < ∞

/-- The homogeneous space `Γ\G`, the oriented orthonormal frame bundle of `Γ\ℍⁿ` (README §1.5). -/
abbrev FrameSpace := Quotient (QuotientGroup.rightRel Γ)

instance : MeasurableSpace (FrameSpace Γ) := borel _

instance : BorelSpace (FrameSpace Γ) := ⟨rfl⟩

/-- The right action `Γx ↦ Γxh` of `G` on `Γ\G`. -/
def rightAct (h : lorentzGroup n) : FrameSpace Γ → FrameSpace Γ :=
  Quotient.map' (· * h) fun x y hxy => by
    rw [QuotientGroup.rightRel_apply] at hxy ⊢
    simpa [mul_assoc] using hxy

/-- The frame flow `g_t(x) = x a_t` (README Conventions and §1.3). -/
def frameFlow (hn : 1 ≤ n) (t : ℝ) : FrameSpace Γ → FrameSpace Γ :=
  rightAct Γ (boost hn t)

/-! ## Layer 2: qualitative dynamics -/

/-- README 2.1. For every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, the frame flow is mixing for the
right-invariant probability `μ` on `Γ\G`. -/
theorem frameFlow_mixing (hn : 2 ≤ n) (hΓ : IsLattice Γ) (μ : Measure (FrameSpace Γ))
    [IsProbabilityMeasure μ] (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ)
    {A B : Set (FrameSpace Γ)} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    Tendsto (fun t => μ.real (A ∩ frameFlow Γ (by omega) t ⁻¹' B)) atTop
      (𝓝 (μ.real A * μ.real B)) :=
  sorry

/-- README 2.2 (Mozes). For every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, the frame flow is mixing of
all orders: for measurable `A₀, …, A_k`, `μ(⋂ᵢ g_{tᵢ}⁻¹ Aᵢ) → ∏ᵢ μ(Aᵢ)` as every gap `t_j − t_i`,
`i < j`, tends to `+∞`. -/
theorem frameFlow_mixing_allOrders (hn : 2 ≤ n) (hΓ : IsLattice Γ) (μ : Measure (FrameSpace Γ))
    [IsProbabilityMeasure μ] (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ) (k : ℕ)
    (A : Fin (k + 1) → Set (FrameSpace Γ)) (hA : ∀ i, MeasurableSet (A i)) :
    Tendsto (fun t : Fin (k + 1) → ℝ => μ.real (⋂ i, frameFlow Γ (by omega) (t i) ⁻¹' A i))
      (⨅ (i : Fin (k + 1)) (j : Fin (k + 1)) (_ : i < j), comap (fun t => t j - t i) atTop)
      (𝓝 (∏ i, μ.real (A i))) :=
  sorry

/-- README 2.4: equidistribution of expanding horospheres. For every lattice `Γ < SO₀(n, 1)`,
`n ≥ 2`, every `ψ ∈ C_c(G)` (restricted to `N⁺`; every `ψ ∈ C_c(N⁺)` extends so) and bounded
continuous `f`, `∫_{N⁺} ψ(u) f(x u a_t) du → ∫ψ du · ∫ f dμ` as `t → +∞`, uniformly for `x` in a
compact set. The Haar measure `du` of `N⁺ = {u : a_t u a_{−t} → 1 as t → +∞}` enters as any
measure `ν` on `G` carried by `N⁺`, invariant under left translation by `N⁺` and finite on compact
sets, that is, a multiple of it. -/
theorem horosphere_equidistribution (hn : 2 ≤ n) (hΓ : IsLattice Γ) (μ : Measure (FrameSpace Γ))
    [IsProbabilityMeasure μ] (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ)
    (ν : Measure (lorentzGroup n)) [IsFiniteMeasureOnCompacts ν]
    (hνN : ν {u | ¬ Tendsto (fun t => boost (by omega) t * u * boost (by omega) (-t)) atTop
      (𝓝 1)} = 0)
    (hν : ∀ u : lorentzGroup n,
      Tendsto (fun t => boost (by omega) t * u * boost (by omega) (-t)) atTop (𝓝 1) →
        MeasurePreserving (u * ·) ν ν)
    {ψ : lorentzGroup n → ℝ} (hψ : Continuous ψ) (hψc : HasCompactSupport ψ)
    (f : BoundedContinuousFunction (FrameSpace Γ) ℝ) {Q : Set (FrameSpace Γ)} (hQ : IsCompact Q) :
    TendstoUniformlyOn (fun t x => ∫ u, ψ u * f (rightAct Γ (u * boost (by omega) t) x) ∂ν)
      (fun _ => (∫ u, ψ u ∂ν) * ∫ y, f y ∂μ) atTop Q :=
  sorry

/-- README 2.5 (Furstenberg; Bowen, Veech). For cocompact `Γ` and `n ≥ 2`, the right action of
the expanding horospherical subgroup `N⁺ = {u : a_t u a_{−t} → 1 as t → +∞}` on `Γ\G` is uniquely
ergodic: every Borel probability `ν` invariant under it is the `G`-invariant probability `μ`. -/
theorem horosphericalFlow_uniquelyErgodic (hn : 2 ≤ n) [DiscreteTopology Γ]
    [CompactSpace (FrameSpace Γ)] (μ : Measure (FrameSpace Γ)) [IsProbabilityMeasure μ]
    (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ) (ν : Measure (FrameSpace Γ))
    [IsProbabilityMeasure ν]
    (hν : ∀ u : lorentzGroup n,
      Tendsto (fun t => boost (by omega) t * u * boost (by omega) (-t)) atTop (𝓝 1) →
        MeasurePreserving (rightAct Γ u) ν ν) :
    ν = μ :=
  sorry

/-- README 2.6 (Eskin–McMullen, Theorem 1.2 with `H = K`): equidistribution of large spheres. For
every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, every `x ∈ Γ\G` and bounded continuous `f`,
`∫_K f(x k a_t) dk → ∫ f dμ` as `t → +∞`, with `K` the stabilizer of `o` and `dk` its Haar
probability, which enters as any left-invariant probability `κ` on `K`. -/
theorem sphere_equidistribution (hn : 2 ≤ n) (hΓ : IsLattice Γ) (μ : Measure (FrameSpace Γ))
    [IsProbabilityMeasure μ] (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ)
    (κ : Measure (MulAction.stabilizer (lorentzGroup n) (basePoint n)))
    [IsProbabilityMeasure κ] [κ.IsMulLeftInvariant] (x : FrameSpace Γ)
    (f : BoundedContinuousFunction (FrameSpace Γ) ℝ) :
    Tendsto (fun t => ∫ k, f (rightAct Γ ((k : lorentzGroup n) * boost (by omega) t) x) ∂κ)
      atTop (𝓝 (∫ y, f y ∂μ)) :=
  sorry

/-- README 2.6 (Eskin–McMullen, Theorem 1.2; Duke–Rudnick–Sarnak): equidistribution of pushed
totally geodesic orbits. For every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, and `1 ≤ k ≤ n − 1`, let
`H = symmetricSubgroup n k`. If `ν` is an `H`-invariant probability on `Γ\G` carried by an orbit
`x H`, then `∫ f(y a_t) dν(y) → ∫ f dμ` as `t → +∞` for every bounded continuous `f`. -/
theorem totallyGeodesic_equidistribution (hn : 2 ≤ n) (hΓ : IsLattice Γ)
    (μ : Measure (FrameSpace Γ)) [IsProbabilityMeasure μ]
    (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ) {k : ℕ} (hk : 1 ≤ k) (hkn : k < n)
    (x : FrameSpace Γ) (ν : Measure (FrameSpace Γ)) [IsProbabilityMeasure ν]
    (hνx : ν {y | ∀ h ∈ symmetricSubgroup n k, rightAct Γ h x ≠ y} = 0)
    (hν : ∀ h ∈ symmetricSubgroup n k, MeasurePreserving (rightAct Γ h) ν ν)
    (f : BoundedContinuousFunction (FrameSpace Γ) ℝ) :
    Tendsto (fun t => ∫ y, f (frameFlow Γ (by omega) t y) ∂ν) atTop (𝓝 (∫ y, f y ∂μ)) :=
  sorry

/-- The volume `ω_{n−1} ∫_0^R sinh^{n−1} s ds` of a hyperbolic ball of radius `R`. -/
def ballVolume (n : ℕ) (R : ℝ) : ℝ :=
  sphereArea n * ∫ s in (0 : ℝ)..R, Real.sinh s ^ (n - 1)

/-- README 2.7 (Eskin–McMullen counting). For every lattice `Γ < SO₀(n, 1)`, `n ≥ 2`, with a
fundamental domain `D` of finite volume, and `x, y ∈ ℍⁿ`, the number of `γ ∈ Γ` with
`d(x, γ y) ≤ R` is asymptotic to `vol(B_R)/vol(D)`. -/
theorem card_dist_le_div_ballVolume_tendsto (hn : 2 ≤ n) [DiscreteTopology Γ]
    {D : Set (Fin (n + 1) → ℝ)} (hD : IsFundamentalDomain Γ D (hyperbolicMeasure n))
    (hDfin : hyperbolicMeasure n D < ∞) {x y : Fin (n + 1) → ℝ} (hx : x ∈ hyperboloid n)
    (hy : y ∈ hyperboloid n) :
    Tendsto (fun R => ({γ : Γ | hyperbolicDist x (γ • y) ≤ R}.ncard : ℝ) /
      (ballVolume n R / (hyperbolicMeasure n D).toReal)) atTop (𝓝 1) :=
  sorry

/-! ## Layer 4: the spectral gap of hyperbolic manifolds -/

/-- README 4.3 (i), the one-dimensional Hardy inequality on a cusp: for `u` of class `C¹` with
compact support and `u 0 = 0`, `ρ² ∫_0^∞ u² e^{−2ρr} dr ≤ ∫_0^∞ u'² e^{−2ρr} dr`. -/
theorem hardy_cusp {ρ : ℝ} (hρ : 0 ≤ ρ) {u : ℝ → ℝ} (hu : ContDiff ℝ 1 u) (hu0 : u 0 = 0)
    (hsupp : HasCompactSupport u) :
    ρ ^ 2 * ∫ r in Ioi (0 : ℝ), u r ^ 2 * Real.exp (-2 * ρ * r) ≤
      ∫ r in Ioi (0 : ℝ), deriv u r ^ 2 * Real.exp (-2 * ρ * r) :=
  sorry

open Bundle TauCeti TauCeti.Manifold in
open scoped ContDiff Manifold in
/-- README 4.2 and 4.4 (the spectral gap). Let `M` be a connected `d`-manifold, `d ≥ 2`, whose
Riemannian metric is a complete metric of constant curvature `−1` (Tau Ceti's `HyperbolicMetric`).
If `M` is compact, or `d = 2, 3` and `M` has finite volume, then `λ₁(M) > 0`: there is `c > 0` with
`c ∫ |F − F̄|² ≤ ∫ |∇F|²` for every smooth `F : M → ℝ` with `F, |∇F| ∈ L²`, `F̄` the mean of `F`
(these `F` are dense in `H¹(M)`, README Conventions). -/
theorem exists_pos_mul_integral_sq_sub_average_le {d : ℕ} (hd : 2 ≤ d) {M : Type*}
    [TopologicalSpace M] [T3Space M] [PreconnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin d)) M]
    [IsManifold (𝓡 d) ∞ M] [LindelofSpace M] [MeasurableSpace M] [BorelSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 d) x)]
    [IsContinuousRiemannianBundle (EuclideanSpace ℝ (Fin d)) (fun x : M ↦ TangentSpace (𝓡 d) x)]
    (g : HyperbolicMetric (I := 𝓡 d) (M := M))
    (hg : (RiemannianBundle.g : RiemannianMetric (fun x : M ↦ TangentSpace (𝓡 d) x)) =
      g.metric.toRiemannianMetric)
    (hM : CompactSpace M ∨ (d = 2 ∨ d = 3) ∧ IsFiniteMeasure (riemannianVolume (𝓡 d) M)) :
    ∃ c : ℝ, 0 < c ∧ ∀ F : M → ℝ, ContMDiff (𝓡 d) 𝓘(ℝ) ∞ F →
      MemLp F 2 (riemannianVolume (𝓡 d) M) →
      MemLp (fun x ↦ ‖mgradient (𝓡 d) F x‖) 2 (riemannianVolume (𝓡 d) M) →
      c * ∫ x, (F x - ⨍ y, F y ∂riemannianVolume (𝓡 d) M) ^ 2 ∂riemannianVolume (𝓡 d) M ≤
        ∫ x, ‖mgradient (𝓡 d) F x‖ ^ 2 ∂riemannianVolume (𝓡 d) M :=
  sorry

/-! ## Layer 6: exponential mixing and effective equidistribution -/

/-- README 6.2 (Moore; Kahn–Markovic, Theorem 4.2 and the Remark after it; the cusped form used by
Kahn–Wright). For `n = 2, 3`, every lattice `Γ < SO₀(n, 1)` (compact quotient or not; virtually
torsion free by README §4.5) and every Hölder exponent `θ ∈ (0, 1]`, there are `C, q > 0` such
that for all continuous `f, g` on `Γ\G` with `|f| ≤ B_f`, `|f(xh) − f(x)| ≤ L_f δ(h)^θ` for
`δ(h) ≤ 1` (and likewise for `g`), and every `t ∈ ℝ`, the correlation of `f ∘ g_t` and `g` is at most
`C e^{−q|t|} (B_f + L_f)(B_g + L_g)`. -/
theorem exponential_mixing_holder (hn : n = 2 ∨ n = 3) (hΓ : IsLattice Γ)
    (μ : Measure (FrameSpace Γ)) [IsProbabilityMeasure μ]
    (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ) {θ : ℝ} (hθ : 0 < θ) (hθ1 : θ ≤ 1) :
    ∃ C q : ℝ, 0 < C ∧ 0 < q ∧
      ∀ (f g : FrameSpace Γ → ℂ) (Bf Lf Bg Lg : ℝ), Continuous f → Continuous g →
        (∀ x, ‖f x‖ ≤ Bf) → (∀ x h, relDist h ≤ 1 →
          ‖f (rightAct Γ h x) - f x‖ ≤ Lf * relDist h ^ θ) →
        (∀ x, ‖g x‖ ≤ Bg) → (∀ x h, relDist h ≤ 1 →
          ‖g (rightAct Γ h x) - g x‖ ≤ Lg * relDist h ^ θ) →
        ∀ t : ℝ, ‖∫ x, f (frameFlow Γ (by omega) t x) * conj (g x) ∂μ -
            (∫ x, f x ∂μ) * conj (∫ x, g x ∂μ)‖ ≤
          C * Real.exp (-q * |t|) * (Bf + Lf) * (Bg + Lg) :=
  sorry

/-- README 6.4. Effective counting: for `Γ` cocompact (any `n ≥ 2`), or `n = 2, 3` and `Γ` any
lattice (virtually torsion free by Selberg's lemma, README §4.5), there is `δ > 0` with
`#{γ : d(x, γy) ≤ R} = vol(B_R)/vol(D) + O(e^{(n−1)(1−δ)R})`. -/
theorem card_dist_le_sub_ballVolume_isBigO (hn : 2 ≤ n) [DiscreteTopology Γ]
    {D : Set (Fin (n + 1) → ℝ)} (hD : IsFundamentalDomain Γ D (hyperbolicMeasure n))
    (hDc : IsCompact (closure D ∩ hyperboloid n) ∨
      (n = 2 ∨ n = 3) ∧ hyperbolicMeasure n D < ∞)
    {x y : Fin (n + 1) → ℝ} (hx : x ∈ hyperboloid n) (hy : y ∈ hyperboloid n) :
    ∃ δ : ℝ, 0 < δ ∧
      (fun R => ({γ : Γ | hyperbolicDist x (γ • y) ≤ R}.ncard : ℝ) -
          ballVolume n R / (hyperbolicMeasure n D).toReal) =O[atTop]
        fun R => Real.exp ((n - 1 : ℝ) * (1 - δ) * R) :=
  sorry

end TauCetiRoadmap.HomogeneousDynamicsOnHyperbolicManifolds
