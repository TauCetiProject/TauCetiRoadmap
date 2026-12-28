module

public import Mathlib
public import TauCeti.Geometry.Manifold.Morse.Basic
public import TauCeti.Geometry.Manifold.Morse.CriticalPoints
public import TauCeti.Geometry.Manifold.ContMDiffMap.Chart.Topology
public import TauCeti.Geometry.Diffeomorphism.Cerf
public import TauCeti.Geometry.Diffeomorphism.Disc

/-!
# Cerf theory: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each admitted with `sorry` where it is a
theorem:

* the triad functions of a compact triad `(W; V₀, V₁)` and the excellent functions (README §1.1),
  and the openness and density of excellent functions in the space of triad functions equal to a
  reference function on a frozen open region (README §1.2);
* birth–death points (README §2.1) and generic paths of functions (README §2.4), stated in the
  preferred extended charts, and Cerf's one-parameter theorem in its relative form: every path of
  triad functions with excellent ends, constant in time on a frozen region `U` free of critical
  points, is approximated, with the same ends and unchanged on `U`, by a generic path
  (README §2.5);
* the function lemma on `S² × ℝ` (README §5.1): a function without critical points equal to the
  height outside `S² × [0, 1]` is joined to the height through such functions;
* `π₀ Diff(D³, ∂) = 0` (README §5.2) and Cerf's theorem `TauCeti.CerfTheorem` (README §5.3).

A path of functions is a function `F : ℝ → W → ℝ`, jointly smooth on `ℝ × W`, constant in `t` for
`t ≤ 0` and for `t ≥ 1` (README, Conventions). Its time derivative at a point is the derivative of
`t ↦ F t x`.

Not stated: handle decompositions and the handle moves (README Layer 3), whose carrier, the
ordered handle decomposition of README §3.2a, needs GeometricTopology §1.3's handle attachment,
which is not in the pinned Tau Ceti; the cornered triads of README §1.3, which need
DifferentialGeometry §5.5b's face structure; and the four-dimensional statements of README
Layer 6, which need gluing of smooth manifolds along boundary components (README §6.1) and the
manifolds `#ₖ(S¹ × S²)` and `♮ₖ(S¹ × D³)` built from it.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.CerfTheory

open Set Metric
open scoped Manifold ContDiff Topology TauCeti.ManifoldWeakWhitney TauCeti.DiffeomorphWeakWhitney

/-! ## Layer 1: triads and excellent functions -/

section Triad

variable {m : ℕ} [NeZero m] {W : Type*} [TopologicalSpace W]
  [ChartedSpace (EuclideanHalfSpace m) W] [IsManifold (𝓡∂ m) ∞ W]

variable (m) in
/-- A **triad function** on the triad `(W; V₀, V₁)` (README §1.1, after GeometricTopology §1.3.1):
a smooth function with values in `[0, 1]`, equal to `0` exactly on `V₀` and to `1` exactly on
`V₁`, with no critical point on the boundary of `W`. That `V₀ ∪ V₁` is the boundary is a
hypothesis of the theorems, not part of this predicate. -/
def IsTriadFunction (V₀ V₁ : Set W) (f : W → ℝ) : Prop :=
  ContMDiff (𝓡∂ m) 𝓘(ℝ) ∞ f ∧ range f ⊆ Icc 0 1 ∧ f ⁻¹' {0} = V₀ ∧ f ⁻¹' {1} = V₁ ∧
    TauCeti.criticalPoints (𝓡∂ m) f ∩ (𝓡∂ m).boundary W = ∅

end Triad

section Excellent

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [TopologicalSpace M] [ChartedSpace H M]

/-- A function is **excellent** (README §1.1) when it is Morse on the interior and takes pairwise
distinct values at its critical points. -/
def IsExcellent (I : ModelWithCorners ℝ E H) (f : M → ℝ) : Prop :=
  TauCeti.IsMorseOn I f (I.interior M) ∧ InjOn f (TauCeti.criticalPoints I f)

/-! ## Layer 2: birth–death points and generic paths -/

/-- A **birth–death point** of `f` (README §2.1), read in the preferred extended chart at `x`: a
critical point whose Hessian has a kernel of dimension one, on whose nonzero vectors the third
derivative does not vanish. -/
def IsBirthDeathPoint (I : ModelWithCorners ℝ E H) (f : M → ℝ) (x : M) : Prop :=
  fderiv ℝ (f ∘ (extChartAt I x).symm) (extChartAt I x x) = 0 ∧
    Module.finrank ℝ
        (LinearMap.ker
          (fderiv ℝ (fderiv ℝ (f ∘ (extChartAt I x).symm)) (extChartAt I x x) :
            E →ₗ[ℝ] E →L[ℝ] ℝ)) = 1 ∧
    ∀ v ∈ LinearMap.ker
        (fderiv ℝ (fderiv ℝ (f ∘ (extChartAt I x).symm)) (extChartAt I x x) :
          E →ₗ[ℝ] E →L[ℝ] ℝ),
      v ≠ 0 → iteratedFDeriv ℝ 3 (f ∘ (extChartAt I x).symm) (extChartAt I x x) (fun _ ↦ v) ≠ 0

/-- A path `F` passes **transversally** through the birth–death point `x` of `F t` (README §2.2):
for a nonzero kernel vector `v` of the Hessian, the time derivative of the chart differential
applied to `v` is nonzero. -/
def IsTransverseBirthDeath (I : ModelWithCorners ℝ E H) (F : ℝ → M → ℝ) (t : ℝ) (x : M) :
    Prop :=
  ∃ v ∈ LinearMap.ker
      (fderiv ℝ (fderiv ℝ (F t ∘ (extChartAt I x).symm)) (extChartAt I x x) :
        E →ₗ[ℝ] E →L[ℝ] ℝ),
    v ≠ 0 ∧ deriv (fun s ↦ fderiv ℝ (F s ∘ (extChartAt I x).symm) (extChartAt I x x) v) t ≠ 0

/-- A **generic path** of functions (README §2.4). Outside finitely many times of `[0, 1]` the
function is excellent. At every time each critical point is nondegenerate or a transversally
crossed birth–death point; there is at most one degenerate critical point, and if there is one
then the critical values are pairwise distinct; and if two distinct critical points share a
value, they are nondegenerate, no other pair of distinct critical points shares a value, and the
two critical values cross with distinct speeds. -/
structure IsGenericPath (I : ModelWithCorners ℝ E H) (F : ℝ → M → ℝ) : Prop where
  finite_exceptional : {t ∈ Icc (0 : ℝ) 1 | ¬ IsExcellent I (F t)}.Finite
  nondegenerate_or_birthDeath : ∀ t, ∀ x ∈ TauCeti.criticalPoints I (F t),
    TauCeti.IsManifoldNondegenerateCriticalPoint I (F t) x ∨
      (IsBirthDeathPoint I (F t) x ∧ IsTransverseBirthDeath I F t x)
  subsingleton_degenerate : ∀ t,
    {x ∈ TauCeti.criticalPoints I (F t) |
      ¬ TauCeti.IsManifoldNondegenerateCriticalPoint I (F t) x}.Subsingleton
  injOn_of_degenerate : ∀ t, ∀ x ∈ TauCeti.criticalPoints I (F t),
    ¬ TauCeti.IsManifoldNondegenerateCriticalPoint I (F t) x →
      InjOn (F t) (TauCeti.criticalPoints I (F t))
  crossing : ∀ t, ∀ x ∈ TauCeti.criticalPoints I (F t), ∀ y ∈ TauCeti.criticalPoints I (F t),
    x ≠ y → F t x = F t y →
      (∀ z ∈ TauCeti.criticalPoints I (F t), ∀ w ∈ TauCeti.criticalPoints I (F t),
        z ≠ w → F t z = F t w → ({z, w} : Set M) = {x, y}) ∧
      deriv (fun s ↦ F s x) t ≠ deriv (fun s ↦ F s y) t

end Excellent

section CerfOneParameter

variable {m : ℕ} [NeZero m] {W : Type*} [TopologicalSpace W] [T2Space W] [CompactSpace W]
  [ChartedSpace (EuclideanHalfSpace m) W] [IsManifold (𝓡∂ m) ∞ W]

/-- **Excellent functions are open and dense on a triad with a frozen region** (README §1.2). Let `f₀`
be a triad function with no critical point on the closure of the open frozen region `U`. In the
space of triad functions equal to `f₀` on `U`, with the subspace topology, the excellent ones form
an open and dense subset. Openness is relative to that space: on a triad with nonempty boundary
the triad functions do not form an open subset of all smooth functions. With `U = ∅` this is the
absolute statement, which GaugeQuiltFieldTheory §3.1 consumes. The hypothesis `hV` makes the whole boundary
`V₀ ∪ V₁`; the relative triads of README §1.2 with part of the boundary in `U` are not covered by
this signature. -/
theorem isOpen_and_dense_excellent_rel {V₀ V₁ U : Set W}
    (hV : V₀ ∪ V₁ = (𝓡∂ m).boundary W) (hV₀₁ : Disjoint V₀ V₁) (hU : IsOpen U)
    (f₀ : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯) (hf₀ : IsTriadFunction m V₀ V₁ f₀)
    (hUcrit : closure U ∩ TauCeti.criticalPoints (𝓡∂ m) f₀ = ∅) :
    (∀ f : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯, IsTriadFunction m V₀ V₁ f → EqOn f f₀ U →
      IsExcellent (𝓡∂ m) f → ∀ᶠ g : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯ in 𝓝 f,
        IsTriadFunction m V₀ V₁ g → EqOn g f₀ U → IsExcellent (𝓡∂ m) g) ∧
    {f : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯ | IsTriadFunction m V₀ V₁ f ∧ EqOn f f₀ U} ⊆
      closure {f : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯ |
        IsTriadFunction m V₀ V₁ f ∧ EqOn f f₀ U ∧ IsExcellent (𝓡∂ m) f} := by
  sorry

/-- **Cerf's one-parameter theorem on a triad with a frozen region** (README §2.5). Let `F` be a path of triad
functions, jointly smooth on `ℝ × W` and constant in time outside `(0, 1)`, with excellent ends,
constant in time on an open frozen region `U` whose closure carries no critical point of `F 0`.
Every weak Whitney neighbourhood of `F` contains a generic path of triad functions with the same
ends, also constant in time outside `(0, 1)`, and equal to `F` on `ℝ × U`. With `U = ∅` this is the
absolute theorem, in the weak Whitney topology with fixed ends, which GaugeQuiltFieldTheory §3.1
consumes; HeegaardFloer M.5 consumes its form on closed manifolds (README §2.5).
The hypothesis `hV` makes the whole boundary `V₀ ∪ V₁`; the relative triads of README §1.2 with
part of the boundary in `U` are not covered by this signature. -/
theorem exists_isGenericPath_mem_nhds {V₀ V₁ U : Set W}
    (hV : V₀ ∪ V₁ = (𝓡∂ m).boundary W) (hV₀₁ : Disjoint V₀ V₁)
    (F : C^∞⟮𝓘(ℝ).prod (𝓡∂ m), ℝ × W; 𝓘(ℝ), ℝ⟯)
    (hF : ∀ t, IsTriadFunction m V₀ V₁ (fun x ↦ F (t, x)))
    (hF₀ : ∀ t ≤ 0, ∀ x, F (t, x) = F (0, x)) (hF₁ : ∀ t ≥ 1, ∀ x, F (t, x) = F (1, x))
    (he₀ : IsExcellent (𝓡∂ m) (fun x ↦ F (0, x))) (he₁ : IsExcellent (𝓡∂ m) (fun x ↦ F (1, x)))
    (hU : IsOpen U) (hFU : ∀ t, ∀ x ∈ U, F (t, x) = F (0, x))
    (hUcrit : closure U ∩ TauCeti.criticalPoints (𝓡∂ m) (fun x ↦ F (0, x)) = ∅)
    {𝒰 : Set C^∞⟮𝓘(ℝ).prod (𝓡∂ m), ℝ × W; 𝓘(ℝ), ℝ⟯} (h𝒰 : 𝒰 ∈ 𝓝 F) :
    ∃ G ∈ 𝒰, IsGenericPath (𝓡∂ m) (fun t x ↦ G (t, x)) ∧
      (∀ t, IsTriadFunction m V₀ V₁ (fun x ↦ G (t, x))) ∧
      (∀ t ≤ 0, ∀ x, G (t, x) = F (0, x)) ∧ (∀ t ≥ 1, ∀ x, G (t, x) = F (1, x)) ∧
      (∀ t, ∀ x ∈ U, G (t, x) = F (t, x)) := by
  sorry

end CerfOneParameter

/-! ## Layer 5: Cerf's theorem -/

/-- The product `S² × ℝ`, on which the function lemma is stated. -/
abbrev SphereTimesLine : Type := sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 × ℝ

/-- **The function lemma** (README §5.1). A smooth function on `S² × ℝ` without critical points,
equal to the height `(x, z) ↦ z` outside `S² × [0, 1]`, is joined to the height by a path of
such functions: a jointly smooth family `L` on `ℝ × (S² × ℝ)`, equal to the height at times
`t ≤ 0`, to the given function at times `t ≥ 1`, and to the height outside `S² × [0, 1]` at every
time. -/
theorem exists_path_height (ℓ : C^∞⟮(𝓡 2).prod 𝓘(ℝ), SphereTimesLine; 𝓘(ℝ), ℝ⟯)
    (hℓ : TauCeti.criticalPoints ((𝓡 2).prod 𝓘(ℝ)) ℓ = ∅)
    (hℓz : ∀ p : SphereTimesLine, p.2 ∉ Icc (0 : ℝ) 1 → ℓ p = p.2) :
    ∃ L : C^∞⟮𝓘(ℝ).prod ((𝓡 2).prod 𝓘(ℝ)), ℝ × SphereTimesLine; 𝓘(ℝ), ℝ⟯,
      (∀ t, TauCeti.criticalPoints ((𝓡 2).prod 𝓘(ℝ)) (fun p ↦ L (t, p)) = ∅) ∧
      (∀ t, ∀ p : SphereTimesLine, p.2 ∉ Icc (0 : ℝ) 1 → L (t, p) = p.2) ∧
      (∀ t ≤ 0, ∀ p : SphereTimesLine, L (t, p) = p.2) ∧
      (∀ t ≥ 1, ∀ p, L (t, p) = ℓ p) := by
  sorry

/-- **`π₀ Diff(D³, ∂) = 0`** (README §5.2): the diffeomorphisms of the closed three-ball fixing
its boundary sphere pointwise form a path-connected space in the weak Whitney topology. -/
theorem pathConnectedSpace_discDiff_three : PathConnectedSpace (TauCeti.DiscDiff 3) := by
  sorry

/-- **Cerf's theorem** (README §5.3), `π₀ Diff⁺(S³) = 0`, in Tau Ceti's orientation-free form: every
diffeomorphism of `S³` is joined in the weak Whitney topology to one induced by an orthogonal
transformation of `ℝ⁴` (Cerf, *Sur les difféomorphismes de la sphère de dimension trois
(Γ₄ = 0)*, main theorem). -/
theorem cerfTheorem : TauCeti.CerfTheorem := by
  sorry

end TauCetiRoadmap.CerfTheory
