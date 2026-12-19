import Mathlib

/-!
# Regular Sturm–Liouville problems

Suggested statements for the roadmap `RegularSturmLiouvilleProblems`: the regular problem
`−(p u′)′ + q u = λ r u` on a compact interval `[a, b]` with separated boundary conditions,
written as the first-order system for `u` and its quasi-derivative `w = p u′`; Prüfer angles,
Sturm's comparison theorem, oscillation theory, Weyl's eigenvalue asymptotics, the Green
operator and the eigenfunction expansion in `L²([a, b], r dx)`.
-/

open Set Filter Topology MeasureTheory Real

namespace TauCetiRoadmap.RegularSturmLiouvilleProblems

/-- 1 (Conventions). Coefficients of a regular Sturm–Liouville equation on `[a, b]`, `a < b`:
`p`, `q`, `r` continuous on `[a, b]`, with `p > 0` and `r > 0` there. -/
structure SLCoeffs (a b : ℝ) where
  /-- The leading coefficient. -/
  p : ℝ → ℝ
  /-- The potential. -/
  q : ℝ → ℝ
  /-- The weight. -/
  r : ℝ → ℝ
  lt : a < b
  continuousOn_p : ContinuousOn p (Icc a b)
  continuousOn_q : ContinuousOn q (Icc a b)
  continuousOn_r : ContinuousOn r (Icc a b)
  pos_p : ∀ x ∈ Icc a b, 0 < p x
  pos_r : ∀ x ∈ Icc a b, 0 < r x

namespace SLCoeffs

variable {a b : ℝ}

/-- 1 (Conventions). `(u, w)` solves `−(p u′)′ + q u = λ r u + r g` on `[a, b]` with
quasi-derivative `w = p u′`: `u′ = w / p` and `w′ = (q − λ r) u − r g`, one-sided at the
endpoints. The homogeneous equation is the case `g = 0`. -/
def IsSolution (C : SLCoeffs a b) (lam : ℝ) (g u w : ℝ → ℝ) : Prop :=
  ∀ x ∈ Icc a b, HasDerivWithinAt u (w x / C.p x) (Icc a b) x ∧
    HasDerivWithinAt w ((C.q x - lam * C.r x) * u x - C.r x * g x) (Icc a b) x

/-- 3 (Conventions). The weighted measure `r dx` on `[a, b]`; the Hilbert space of the problem
is `Lp ℝ 2 C.weight`. -/
noncomputable def weight (C : SLCoeffs a b) : Measure ℝ :=
  (volume.restrict (Icc a b)).withDensity fun x => ENNReal.ofReal (C.r x)

end SLCoeffs

/-- 1 (Conventions). `θ` is a Prüfer angle of `(u, w)` on `[a, b]`: a continuous function with
`u = ρ sin θ` and `w = ρ cos θ`, where `ρ = √(u² + w²)`. -/
def IsPruferAngle (a b : ℝ) (u w θ : ℝ → ℝ) : Prop :=
  ContinuousOn θ (Icc a b) ∧ ∀ x ∈ Icc a b,
    u x = √(u x ^ 2 + w x ^ 2) * Real.sin (θ x) ∧ w x = √(u x ^ 2 + w x ^ 2) * Real.cos (θ x)

noncomputable section

/-- 2 (Conventions; copied verbatim from SpecialFunctionsMathieu, Conventions). The `m`-th
smallest element of a set of reals, counted from `0`. Used only for sets that are closed,
discrete, bounded below and infinite. -/
def nthLeast (S : Set ℝ) : ℕ → ℝ
  | 0 => sInf S
  | m + 1 => sInf (S ∩ Ioi (nthLeast S m))

end

/-- 2 (Conventions). A regular Sturm–Liouville problem: coefficients on `[a, b]` and separated
boundary conditions `cos α · u(a) − sin α · w(a) = 0`, `cos β · u(b) − sin β · w(b) = 0`,
normalised by `α ∈ [0, π)` and `β ∈ (0, π]`. -/
structure RegularSLProblem (a b : ℝ) extends SLCoeffs a b where
  /-- The boundary angle at `a`. -/
  α : ℝ
  /-- The boundary angle at `b`. -/
  β : ℝ
  α_mem : α ∈ Ico 0 π
  β_mem : β ∈ Ioc 0 π

namespace RegularSLProblem

variable {a b : ℝ}

/-- 2 (Conventions). `(u, w)` satisfies both boundary conditions of `P`. -/
def SatisfiesBC (P : RegularSLProblem a b) (u w : ℝ → ℝ) : Prop :=
  Real.cos P.α * u a - Real.sin P.α * w a = 0 ∧ Real.cos P.β * u b - Real.sin P.β * w b = 0

/-- 2 (Conventions). `(u, w)` is an eigenfunction of `P` for `lam`: a solution of the homogeneous
equation, not identically zero on `[a, b]`, satisfying both boundary conditions. -/
def IsEigenfunction (P : RegularSLProblem a b) (lam : ℝ) (u w : ℝ → ℝ) : Prop :=
  P.IsSolution lam 0 u w ∧ (∃ x ∈ Icc a b, u x ≠ 0) ∧ P.SatisfiesBC u w

/-- 2 (Conventions). `lam` is an eigenvalue of `P`. -/
def IsEigenvalue (P : RegularSLProblem a b) (lam : ℝ) : Prop :=
  ∃ u w, P.IsEigenfunction lam u w

/-- 2 (Conventions). The number of eigenvalues of `P` below `lam`, in `ℕ∞`. -/
noncomputable def eigenvalueCount (P : RegularSLProblem a b) (lam : ℝ) : ℕ∞ :=
  {μ | P.IsEigenvalue μ ∧ μ < lam}.encard

/-- 2 (Conventions). The `n`-th eigenvalue, counted from `0`: the `n`-th smallest element of the
set of eigenvalues, in the sense of `nthLeast`. -/
noncomputable def eigenvalue (P : RegularSLProblem a b) (n : ℕ) : ℝ :=
  nthLeast {lam | P.IsEigenvalue lam} n

end RegularSLProblem

open RegularSLProblem

variable {a b : ℝ}

/-- 1.1. Prüfer variables. For a nontrivial solution of the homogeneous equation, `u² + w² > 0`
on `[a, b]`; a Prüfer angle exists with any admissible value at a point `c ∈ [a, b]`; and every
Prüfer angle solves `θ′ = cos² θ / p + (λ r − q) sin² θ` and, once at or above a multiple
`k π`, stays strictly above it to the right. -/
theorem exists_isPruferAngle (C : SLCoeffs a b) {lam : ℝ} {u w : ℝ → ℝ}
    (hsol : C.IsSolution lam 0 u w) (hne : ∃ x ∈ Icc a b, u x ≠ 0 ∨ w x ≠ 0) :
    (∀ x ∈ Icc a b, 0 < u x ^ 2 + w x ^ 2) ∧
    (∀ c ∈ Icc a b, ∀ θc : ℝ, u c = √(u c ^ 2 + w c ^ 2) * Real.sin θc →
      w c = √(u c ^ 2 + w c ^ 2) * Real.cos θc → ∃ θ, IsPruferAngle a b u w θ ∧ θ c = θc) ∧
    ∀ θ, IsPruferAngle a b u w θ →
      (∀ x ∈ Icc a b, HasDerivWithinAt θ
        (Real.cos (θ x) ^ 2 / C.p x + (lam * C.r x - C.q x) * Real.sin (θ x) ^ 2) (Icc a b) x) ∧
      ∀ k : ℤ, ∀ x ∈ Icc a b, k * π ≤ θ x → ∀ y ∈ Ioc x b, k * π < θ y := by
  sorry

/-- 1.2. The zero count (Teschl, Lemma 5.14). For a nontrivial solution with Prüfer angle `θ`, the
zeros of `u` in `(a, b)` are finite in number, and their number is
`⌈θ(b)/π⌉ − ⌊θ(a)/π⌋ − 1`. -/
theorem zeroCount_eq_ceil_sub_floor (C : SLCoeffs a b) {lam : ℝ} {u w θ : ℝ → ℝ}
    (hsol : C.IsSolution lam 0 u w) (hne : ∃ x ∈ Icc a b, u x ≠ 0 ∨ w x ≠ 0)
    (hθ : IsPruferAngle a b u w θ) :
    {x | x ∈ Ioo a b ∧ u x = 0}.Finite ∧
      (({x | x ∈ Ioo a b ∧ u x = 0}.ncard : ℤ) = ⌈θ b / π⌉ - ⌊θ a / π⌋ - 1) := by
  sorry

/-- 1.3. Comparison of Prüfer angles (Teschl, Lemma 5.19, first two parts, with a corrected
third part). If `p₁ ≤ p₀` and `λ₀ r₀ − q₀ ≤ λ₁ r₁ − q₁` on `[a, b]` and `θ₀(c) ≤ θ₁(c)`, then
`θ₀ ≤ θ₁` on `[c, b]`, a strict inequality persists to the right, and equality at
`d > c` forces `θ₀ = θ₁` on `[c, d]` with both coefficient differences annihilated there. -/
theorem pruferAngle_comparison (C₀ C₁ : SLCoeffs a b) {lam₀ lam₁ : ℝ}
    {u₀ w₀ θ₀ u₁ w₁ θ₁ : ℝ → ℝ}
    (hp : ∀ x ∈ Icc a b, C₁.p x ≤ C₀.p x)
    (hQ : ∀ x ∈ Icc a b, lam₀ * C₀.r x - C₀.q x ≤ lam₁ * C₁.r x - C₁.q x)
    (h₀ : C₀.IsSolution lam₀ 0 u₀ w₀) (h₀ne : ∃ x ∈ Icc a b, u₀ x ≠ 0 ∨ w₀ x ≠ 0)
    (hθ₀ : IsPruferAngle a b u₀ w₀ θ₀)
    (h₁ : C₁.IsSolution lam₁ 0 u₁ w₁) (h₁ne : ∃ x ∈ Icc a b, u₁ x ≠ 0 ∨ w₁ x ≠ 0)
    (hθ₁ : IsPruferAngle a b u₁ w₁ θ₁)
    {c : ℝ} (hc : c ∈ Icc a b) (hcθ : θ₀ c ≤ θ₁ c) :
    (∀ x ∈ Icc c b, θ₀ x ≤ θ₁ x) ∧
    (∀ x ∈ Icc c b, θ₀ x < θ₁ x → ∀ y ∈ Icc x b, θ₀ y < θ₁ y) ∧
    ∀ d ∈ Ioc c b, θ₀ d = θ₁ d → ∀ x ∈ Icc c d, θ₀ x = θ₁ x ∧
      (1 / C₁.p x - 1 / C₀.p x) * Real.cos (θ₀ x) ^ 2 = 0 ∧
      ((lam₁ * C₁.r x - C₁.q x) - (lam₀ * C₀.r x - C₀.q x)) * Real.sin (θ₀ x) ^ 2 = 0 := by
  sorry

/-- 1.4. Sturm's comparison theorem in Picone's form with Wronskian end conditions (Teschl,
Theorem 5.20). If `p₁ ≤ p₀`, `λ₀ r₀ − q₀ ≤ λ₁ r₁ − q₁` on `[a, b]`, and at each end of
`[c, d] ⊆ [a, b]` either the Wronskian `u₀ w₁ − w₀ u₁` or `u₀` vanishes, then `u₁` has a zero in
`(c, d)` or is a constant multiple of `u₀` on `[c, d]`. -/
theorem sturm_picone_wronskian (C₀ C₁ : SLCoeffs a b) {lam₀ lam₁ : ℝ} {u₀ w₀ u₁ w₁ : ℝ → ℝ}
    (hp : ∀ x ∈ Icc a b, C₁.p x ≤ C₀.p x)
    (hQ : ∀ x ∈ Icc a b, lam₀ * C₀.r x - C₀.q x ≤ lam₁ * C₁.r x - C₁.q x)
    (h₀ : C₀.IsSolution lam₀ 0 u₀ w₀) (h₀ne : ∃ x ∈ Icc a b, u₀ x ≠ 0 ∨ w₀ x ≠ 0)
    (h₁ : C₁.IsSolution lam₁ 0 u₁ w₁)
    {c d : ℝ} (hac : a ≤ c) (hcd : c < d) (hdb : d ≤ b)
    (hc : u₀ c * w₁ c - w₀ c * u₁ c = 0 ∨ u₀ c = 0)
    (hd : u₀ d * w₁ d - w₀ d * u₁ d = 0 ∨ u₀ d = 0) :
    (∃ x ∈ Ioo c d, u₁ x = 0) ∨ ∃ k : ℝ, ∀ x ∈ Icc c d, u₁ x = k * u₀ x := by
  sorry

/-- 2.1. Counting eigenvalues by the Prüfer angle (Teschl, Lemmas 5.15–5.16). Let `(u, w)` solve
the homogeneous equation with `u(a) = sin α`, `w(a) = cos α`, and let `θ` be its Prüfer angle
with `θ(a) = α`. Then `λ` is an eigenvalue iff `θ(b) = β + n π` for some `n : ℕ`, and the number
of eigenvalues below `λ` is `⌈(θ(b) − β)/π⌉`. -/
theorem eigenvalueCount_eq_ceil (P : RegularSLProblem a b) {lam : ℝ} {u w θ : ℝ → ℝ}
    (hsol : P.IsSolution lam 0 u w) (hua : u a = Real.sin P.α) (hwa : w a = Real.cos P.α)
    (hθ : IsPruferAngle a b u w θ) (hθa : θ a = P.α) :
    (P.IsEigenvalue lam ↔ ∃ n : ℕ, θ b = P.β + n * π) ∧
      P.eigenvalueCount lam = ((⌈(θ b - P.β) / π⌉).toNat : ℕ∞) := by
  sorry

/-- 2.2. Sturm's oscillation theorem (Teschl, Theorems 5.17 and 5.18). The eigenvalues are simple
and form a strictly increasing sequence `E₀ < E₁ < ⋯` tending to `∞`, with exactly `n`
eigenvalues below `Eₙ`; every eigenfunction for `Eₙ` has exactly `n` zeros in `(a, b)`; and
under the Dirichlet condition at `b` (`β = π`) the number of eigenvalues below `λ` is the number of
zeros in `(a, b)` of the solution with `u(a) = sin α`, `w(a) = cos α`. -/
theorem oscillation_theorem (P : RegularSLProblem a b) :
    StrictMono P.eigenvalue ∧ Tendsto P.eigenvalue atTop atTop ∧
    (∀ lam, P.IsEigenvalue lam ↔ ∃ n, P.eigenvalue n = lam) ∧
    (∀ n, P.eigenvalueCount (P.eigenvalue n) = n) ∧
    (∀ lam u w u' w', P.IsEigenfunction lam u w → P.IsEigenfunction lam u' w' →
      ∃ k : ℝ, ∀ x ∈ Icc a b, u' x = k * u x) ∧
    (∀ n u w, P.IsEigenfunction (P.eigenvalue n) u w →
      {x | x ∈ Ioo a b ∧ u x = 0}.encard = n) ∧
    (P.β = π → ∀ lam u w, P.IsSolution lam 0 u w → u a = Real.sin P.α → w a = Real.cos P.α →
      P.eigenvalueCount lam = {x | x ∈ Ioo a b ∧ u x = 0}.encard) := by
  sorry

/-- 2.3. Interlacing of zeros (Teschl, Lemma 5.21). Let `u` be an eigenfunction for `Eₙ` and `u'`
one for `Eₙ₊₁`. They have no common zero in `(a, b)`, and between two consecutive points of
`{a} ∪ {zeros of u in (a, b)} ∪ {b}` the function `u'` has exactly one zero. -/
theorem zeros_interlace (P : RegularSLProblem a b) (n : ℕ) {u w u' w' : ℝ → ℝ}
    (h : P.IsEigenfunction (P.eigenvalue n) u w)
    (h' : P.IsEigenfunction (P.eigenvalue (n + 1)) u' w') :
    (∀ x ∈ Ioo a b, u x = 0 → u' x ≠ 0) ∧
    ∀ s t, (s = a ∨ (s ∈ Ioo a b ∧ u s = 0)) → (t = b ∨ (t ∈ Ioo a b ∧ u t = 0)) → s < t →
      (∀ x ∈ Ioo s t, u x ≠ 0) → ∃! z, z ∈ Ioo s t ∧ u' z = 0 := by
  sorry

/-- 2.4. Weyl's eigenvalue asymptotics (Teschl, Lemma 5.24 and Theorem 5.25). If `p r` has a
continuous derivative on `[a, b]`, then `Eₙ = π² n² / (∫ₐᵇ √(r/p))² + O(n)`. -/
theorem weyl_asymptotics (P : RegularSLProblem a b)
    (hpr : ∃ g : ℝ → ℝ, ContinuousOn g (Icc a b) ∧
      ∀ x ∈ Icc a b, HasDerivWithinAt (fun y => P.p y * P.r y) (g x) (Icc a b) x) :
    ∃ K : ℝ, ∀ n : ℕ, |P.eigenvalue n - π ^ 2 * (n : ℝ) ^ 2 /
      (∫ x in a..b, √(P.r x / P.p x)) ^ 2| ≤ K * ((n : ℝ) + 1) := by
  sorry

/-- 3.1. The Green function and the resolvent (Teschl, Lemmas 5.9–5.10 and (5.64)–(5.69)). If `λ`
is not an eigenvalue, there is a continuous symmetric kernel `G` on `[a, b]²` such that for every
continuous `g` the boundary problem `(L − λ) f = g` has exactly one solution, namely
`f(x) = ∫ₐᵇ G(x, t) g(t) r(t) dt`, and the same kernel defines a compact symmetric operator on
`L²([a, b], r dx)`. -/
theorem exists_greenFunction (P : RegularSLProblem a b) {lam : ℝ} (hlam : ¬ P.IsEigenvalue lam) :
    ∃ G : ℝ → ℝ → ℝ, ContinuousOn (Function.uncurry G) (Icc a b ×ˢ Icc a b) ∧
      (∀ x ∈ Icc a b, ∀ t ∈ Icc a b, G x t = G t x) ∧
      (∀ g : ℝ → ℝ, ContinuousOn g (Icc a b) →
        ∃ w, P.IsSolution lam g (fun x => ∫ t in a..b, G x t * g t * P.r t) w ∧
          P.SatisfiesBC (fun x => ∫ t in a..b, G x t * g t * P.r t) w) ∧
      (∀ g f w : ℝ → ℝ, ContinuousOn g (Icc a b) → P.IsSolution lam g f w → P.SatisfiesBC f w →
        ∀ x ∈ Icc a b, f x = ∫ t in a..b, G x t * g t * P.r t) ∧
      ∃ R : Lp ℝ 2 P.weight →L[ℝ] Lp ℝ 2 P.weight, IsCompactOperator R ∧
        (R : Lp ℝ 2 P.weight →ₗ[ℝ] Lp ℝ 2 P.weight).IsSymmetric ∧
        ∀ g : Lp ℝ 2 P.weight,
          (R g : ℝ → ℝ) =ᵐ[P.weight] fun x => ∫ t in a..b, G x t * g t * P.r t := by
  sorry

/-- 3.2. The expansion theorem (Teschl, Theorem 5.11). There is a Hilbert basis `(bₙ)` of
`L²([a, b], r dx)` with `bₙ` (almost everywhere) an eigenfunction for the `n`-th eigenvalue. -/
theorem exists_hilbertBasis_eigenfunctions (P : RegularSLProblem a b) :
    ∃ (B : HilbertBasis ℕ ℝ (Lp ℝ 2 P.weight)) (u w : ℕ → ℝ → ℝ),
      ∀ n, P.IsEigenfunction (P.eigenvalue n) (u n) (w n) ∧ (B n : ℝ → ℝ) =ᵐ[P.weight] u n := by
  sorry

/-- 3.3. Uniform convergence of the eigenfunction expansion (Teschl, Theorem 5.11, last part). For
a Hilbert basis of eigenfunctions as in 3.2 and every `f` in the domain of `L` (a solution of
`L f = g` with `g` continuous satisfying both boundary conditions), the series
`∑ₙ (∫ₐᵇ uₙ f r) uₙ` converges to `f` uniformly on `[a, b]`. -/
theorem tendstoUniformlyOn_eigenfunctionExpansion (P : RegularSLProblem a b)
    (B : HilbertBasis ℕ ℝ (Lp ℝ 2 P.weight)) (u w : ℕ → ℝ → ℝ)
    (hB : ∀ n, P.IsEigenfunction (P.eigenvalue n) (u n) (w n) ∧ (B n : ℝ → ℝ) =ᵐ[P.weight] u n)
    {f wf g : ℝ → ℝ} (hg : ContinuousOn g (Icc a b)) (hf : P.IsSolution 0 g f wf)
    (hbc : P.SatisfiesBC f wf) :
    TendstoUniformlyOn
      (fun N x => ∑ n ∈ Finset.range N, (∫ t in a..b, u n t * f t * P.r t) * u n x) f atTop
      (Icc a b) := by
  sorry

end TauCetiRoadmap.RegularSturmLiouvilleProblems
