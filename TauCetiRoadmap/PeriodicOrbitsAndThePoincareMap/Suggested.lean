import Mathlib
import TauCeti.Geometry.Manifold.Flow.HittingTime

/-!
# Periodic orbits and the Poincaré map: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions they
need; every definition has a real body.

The headline theorems are:

* `charpoly_monodromy_eq`: the characteristic polynomial of the monodromy of a periodic orbit is
  `X - 1` times that of the derivative of the Poincaré map on the tangent space of the section;
* `isOrbitallyStable_iff_isStableFixedPointOn` and `isAsymptoticallyOrbitallyStable_iff`: a
  periodic orbit is (asymptotically) orbitally stable exactly when its point is an
  (asymptotically) stable fixed point of the Poincaré map on a transverse section;
* `isAsymptoticallyOrbitallyStable_of_multipliers`: a periodic orbit whose monodromy has
  characteristic polynomial `(X - 1) * q`, with every complex root of `q` in the open unit disc,
  is asymptotically orbitally stable;
* `planar_orbitalStability_of_integral_divergence`: in the plane, the sign of the integral of
  the divergence along a periodic orbit decides its stability;
* `exists_contDiff_periodicOrbit`: a periodic orbit whose multiplier `1` is simple persists, with
  a smooth family of periodic points, under a smooth change of the field.

Vector fields are Tau Ceti's sections `v : (x : M) → TangentSpace I x` of a finite-dimensional
boundaryless manifold, with maximal flow `TauCeti.flowOf` defined on `TauCeti.flowDomain`; an open
subset `U` of a finite-dimensional real normed space `E` is such a manifold, with the field
`fieldOn U f`, whose integral curves are the solutions of `x′ = f(x)` in `U`
(`isMIntegralCurveOn_fieldOn_iff`, `flowOf_fieldOn_eq_of_isIntegralCurveOn`). Hitting times of
transverse sections are `TauCeti.flowHittingTime`.
-/

noncomputable section

open Set Filter Topology Polynomial Manifold TauCeti
open scoped ContDiff Manifold Topology

namespace TauCetiRoadmap.PeriodicOrbitsAndThePoincareMap

/-! ## Layer 1: stable fixed points of maps -/

section FixedPoints

variable {X : Type*} [TopologicalSpace X]

/-- 1.1 `p` is a stable fixed point of `P` on the set `A`: for every neighbourhood `W` of `p`
there is a neighbourhood `V` of `p` whose points in `A` have all their iterates in `W`. -/
def IsStableFixedPointOn (P : X → X) (A : Set X) (p : X) : Prop :=
  ∀ W ∈ 𝓝 p, ∃ V ∈ 𝓝 p, ∀ x ∈ V ∩ A, ∀ m : ℕ, P^[m] x ∈ W

/-- 1.1 `p` is an asymptotically stable fixed point of `P` on `A`: it is stable, and the iterates
of every point of `A` near `p` converge to `p`. -/
def IsAsymptoticallyStableFixedPointOn (P : X → X) (A : Set X) (p : X) : Prop :=
  IsStableFixedPointOn P A p ∧
    ∃ V ∈ 𝓝 p, ∀ x ∈ V ∩ A, Tendsto (fun m : ℕ ↦ P^[m] x) atTop (𝓝 p)

end FixedPoints

section AttractingFixedPoint

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- 1.2 A fixed point of a map differentiable there, all complex roots of the characteristic
polynomial of whose derivative have modulus less than `1`, is asymptotically stable. -/
theorem isAsymptoticallyStableFixedPointOn_of_roots {g : E → E} {p : E} (hgp : g p = p)
    (hg : DifferentiableAt ℝ g p)
    (hroots : ∀ z ∈ (LinearMap.charpoly (fderiv ℝ g p : E →ₗ[ℝ] E)).aroots ℂ, ‖z‖ < 1) :
    IsAsymptoticallyStableFixedPointOn g univ p := by
  sorry

end AttractingFixedPoint

/-! ## Layer 2: the Poincaré map and the monodromy -/

section OpenSets

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 2.1 The vector field on the open set `U`, seen as a manifold modelled on `E`, given by a
map `f : E → E`. -/
def fieldOn (U : TopologicalSpace.Opens E) (f : E → E) : (x : U) → TangentSpace 𝓘(ℝ, E) x :=
  fun x ↦ f x

/-- 2.1 `fieldOn U f` is a `C^n` vector field on the manifold `U` exactly when `f` is `C^n` on
`U`. -/
theorem contMDiff_fieldOn_iff (U : TopologicalSpace.Opens E) {f : E → E} {n : ℕ∞} :
    CMDiff n (fun y : U ↦ (⟨y, fieldOn U f y⟩ : TangentBundle 𝓘(ℝ, E) U)) ↔
      ContDiffOn ℝ n f U := by
  sorry

/-- 2.1 A curve in `U` is an integral curve of `fieldOn U f` on a set `J` exactly when, read in
`E`, it solves `x′ = f(x)` on `J`. -/
theorem isMIntegralCurveOn_fieldOn_iff (U : TopologicalSpace.Opens E) {f : E → E} {γ : ℝ → U}
    {J : Set ℝ} :
    IsMIntegralCurveOn γ (fieldOn U f) J ↔
      IsIntegralCurveOn (fun t ↦ (γ t : E)) (fun _ ↦ f) J := by
  sorry

/-- 2.1 For `f` of class `C¹` on `U`, the maximal flow of `fieldOn U f`, read in `E`, solves
`x′ = f(x)` on the maximal interval. -/
theorem isIntegralCurveOn_flowOf_fieldOn (U : TopologicalSpace.Opens E) {f : E → E}
    (hf : ContDiffOn ℝ 1 f U) (p : U) :
    IsIntegralCurveOn (fun t ↦ ((flowOf (fieldOn U f) t p : U) : E)) (fun _ ↦ f)
      {t | (t, p) ∈ flowDomain (fieldOn U f)} := by
  sorry

/-- 2.1 For `f` of class `C¹` on `U`, a solution of `x′ = f(x)` with values in `U` on an open
interval `J` containing `0` is defined, as the flow of `fieldOn U f` through its value at `0`, on
all of `J`, and equals that flow there. -/
theorem flowOf_fieldOn_eq_of_isIntegralCurveOn (U : TopologicalSpace.Opens E) {f : E → E}
    (hf : ContDiffOn ℝ 1 f U) {η : ℝ → E} {J : Set ℝ} (hJ : IsOpen J) (hJc : J.OrdConnected)
    (h0 : (0 : ℝ) ∈ J) (hηU : ∀ t ∈ J, η t ∈ U) (hη : IsIntegralCurveOn η (fun _ ↦ f) J) :
    ∀ t ∈ J, (t, (⟨η 0, hηU 0 h0⟩ : U)) ∈ flowDomain (fieldOn U f) ∧
      ((flowOf (fieldOn U f) t ⟨η 0, hηU 0 h0⟩ : U) : E) = η t := by
  sorry

/-- 2.1 A `T`-periodic solution of `x′ = f(x)` on `ℝ` with values in `U` makes its value at `0`
a periodic point of `fieldOn U f` with period `T`. -/
theorem flowOf_fieldOn_eq_self_of_periodic (U : TopologicalSpace.Opens E) {f : E → E}
    (hf : ContDiffOn ℝ 1 f U) {η : ℝ → E} (hηU : ∀ t, η t ∈ U)
    (hη : IsIntegralCurve η (fun _ ↦ f)) {T : ℝ} (hT : Function.Periodic η T) :
    (T, (⟨η 0, hηU 0⟩ : U)) ∈ flowDomain (fieldOn U f) ∧
      flowOf (fieldOn U f) T ⟨η 0, hηU 0⟩ = ⟨η 0, hηU 0⟩ := by
  sorry

end OpenSets

section PoincareMap

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
  [T2Space M] [IsManifold I 1 M] [BoundarylessManifold I M]

/-- 2.2 The monodromy of the field `v` at `p` over time `T`: the derivative at `p` of the
time-`T` map of the maximal flow, an endomorphism of the model space `E`. -/
def monodromy (v : (x : M) → TangentSpace I x) (T : ℝ) (p : M) : E →L[ℝ] E :=
  mfderiv I I (flowOf v T) p

/-- 2.2 The Poincaré map of the section `{z | S z = S p}` through `p`, for the return time near
`T`: each `z` near `p` is carried by the flow for its hitting time of the level of `S` through
`flowOf v T p`. -/
def poincareMap (v : (x : M) → TangentSpace I x) (S : M → ℝ) (T : ℝ) (p : M) : M → M :=
  fun z ↦ flowOf v (flowHittingTime v S T p z) z

/-- 2.2 The derivative at `p` of the function `S`, a linear form on the model space `E`. -/
def sectionForm (S : M → ℝ) (p : M) : E →L[ℝ] ℝ :=
  mvfderiv I S p

/-- 2.2 The derivative at `p` of the Poincaré map, an endomorphism of the model space `E`. -/
def poincareDeriv (v : (x : M) → TangentSpace I x) (S : M → ℝ) (T : ℝ) (p : M) : E →L[ℝ] E :=
  mfderiv I I (poincareMap v S T p) p

/-- 2.3 The derivative `D` of the Poincaré map at a periodic point maps into the tangent space
`ker ℓ` of the section, `ℓ` the derivative of `S`, kills the field, and the characteristic
polynomial and determinant of the monodromy are `X - 1` times, respectively equal to, those of
`D` on `ker ℓ`. -/
theorem charpoly_monodromy_eq {v : (x : M) → TangentSpace I x}
    (hv : CMDiff 1 (fun y ↦ (⟨y, v y⟩ : TangentBundle I M))) {S : M → ℝ} {T : ℝ} {p : M}
    (hT : (T, p) ∈ flowDomain v) (hper : flowOf v T p = p) (hS : ContMDiffAt I 𝓘(ℝ) 1 S p)
    (hSv : mvfderiv I S p (v p) ≠ 0) :
    (sectionForm (I := I) S p).comp (poincareDeriv v S T p) = 0 ∧
      poincareDeriv v S T p (v p) = 0 ∧
      ∃ h : ∀ w ∈ LinearMap.ker (sectionForm (I := I) S p : E →ₗ[ℝ] ℝ),
          (poincareDeriv v S T p : E →ₗ[ℝ] E) w ∈
            LinearMap.ker (sectionForm (I := I) S p : E →ₗ[ℝ] ℝ),
        LinearMap.charpoly (monodromy v T p : E →ₗ[ℝ] E) =
            (X - 1) * LinearMap.charpoly ((poincareDeriv v S T p : E →ₗ[ℝ] E).restrict h) ∧
          LinearMap.det (monodromy v T p : E →ₗ[ℝ] E) =
            LinearMap.det ((poincareDeriv v S T p : E →ₗ[ℝ] E).restrict h) := by
  sorry

end PoincareMap

section Liouville

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- 2.4 Liouville's formula for the maximal flow of a `C¹` field on an open set: the determinant
of the derivative of the time-`T` map at `p` is the exponential of the integral of the
divergence along the trajectory. -/
theorem det_monodromy_eq_exp_integral (U : TopologicalSpace.Opens E) {f : E → E}
    (hf : ContDiffOn ℝ 1 f U) {T : ℝ} {p : U} (hT : (T, p) ∈ flowDomain (fieldOn U f)) :
    LinearMap.det (monodromy (fieldOn U f) T p : E →ₗ[ℝ] E) =
      Real.exp (∫ t in (0 : ℝ)..T,
        LinearMap.trace ℝ E (fderiv ℝ f ((flowOf (fieldOn U f) t p : U) : E) : E →ₗ[ℝ] E)) := by
  sorry

end Liouville

/-! ## Layer 3: orbital stability -/

section OrbitalStability

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]

/-- 3.1 The set `K` is orbitally stable for `v`: for every neighbourhood `U` of `K` there is a
neighbourhood `V` of `K` from every point of which the maximal flow is defined for all
nonnegative times and stays in `U`. -/
def IsOrbitallyStable (v : (x : M) → TangentSpace I x) (K : Set M) : Prop :=
  ∀ U ∈ 𝓝ˢ K, ∃ V ∈ 𝓝ˢ K, ∀ x ∈ V, ∀ t : ℝ, 0 ≤ t → (t, x) ∈ flowDomain v ∧ flowOf v t x ∈ U

/-- 3.1 `K` is asymptotically orbitally stable: it is orbitally stable, and from every point of
some neighbourhood of `K` the flow is defined for all nonnegative times and enters every
neighbourhood of `K` for good. -/
def IsAsymptoticallyOrbitallyStable (v : (x : M) → TangentSpace I x) (K : Set M) : Prop :=
  IsOrbitallyStable v K ∧ ∃ V ∈ 𝓝ˢ K, ∀ x ∈ V,
    (∀ t : ℝ, 0 ≤ t → (t, x) ∈ flowDomain v) ∧ Tendsto (fun t ↦ flowOf v t x) atTop (𝓝ˢ K)

end OrbitalStability

section ReturnMap

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
  [T2Space M] [IsManifold I 1 M] [BoundarylessManifold I M]

/-- 3.2 A periodic orbit is orbitally stable exactly when its point `p` is a stable fixed point
of the Poincaré map on a transverse section through `p`. -/
theorem isOrbitallyStable_iff_isStableFixedPointOn {v : (x : M) → TangentSpace I x}
    (hv : CMDiff 1 (fun y ↦ (⟨y, v y⟩ : TangentBundle I M))) {S : M → ℝ} {T : ℝ} {p : M}
    (hT0 : 0 < T) (hT : (T, p) ∈ flowDomain v) (hper : flowOf v T p = p)
    (hS : ContMDiffAt I 𝓘(ℝ) 1 S p) (hSv : mvfderiv I S p (v p) ≠ 0) :
    IsOrbitallyStable v (range fun t ↦ flowOf v t p) ↔
      IsStableFixedPointOn (poincareMap v S T p) {z | S z = S p} p := by
  sorry

/-- 3.3 A periodic orbit is asymptotically orbitally stable exactly when its point `p` is an
asymptotically stable fixed point of the Poincaré map on a transverse section through `p`. -/
theorem isAsymptoticallyOrbitallyStable_iff {v : (x : M) → TangentSpace I x}
    (hv : CMDiff 1 (fun y ↦ (⟨y, v y⟩ : TangentBundle I M))) {S : M → ℝ} {T : ℝ} {p : M}
    (hT0 : 0 < T) (hT : (T, p) ∈ flowDomain v) (hper : flowOf v T p = p)
    (hS : ContMDiffAt I 𝓘(ℝ) 1 S p) (hSv : mvfderiv I S p (v p) ≠ 0) :
    IsAsymptoticallyOrbitallyStable v (range fun t ↦ flowOf v t p) ↔
      IsAsymptoticallyStableFixedPointOn (poincareMap v S T p) {z | S z = S p} p := by
  sorry

/-- 3.4 Andronov–Witt: if the monodromy of a periodic orbit through a point where the field does
not vanish has characteristic polynomial `(X - 1) * q` with every complex root of `q` of modulus
less than `1`, the orbit is asymptotically orbitally stable. -/
theorem isAsymptoticallyOrbitallyStable_of_multipliers {v : (x : M) → TangentSpace I x}
    (hv : CMDiff 1 (fun y ↦ (⟨y, v y⟩ : TangentBundle I M))) {T : ℝ} {p : M} (hT0 : 0 < T)
    (hT : (T, p) ∈ flowDomain v) (hper : flowOf v T p = p) (hvp : v p ≠ 0) {q : ℝ[X]}
    (hq : LinearMap.charpoly (monodromy v T p : E →ₗ[ℝ] E) = (X - 1) * q)
    (hroots : ∀ z ∈ q.aroots ℂ, ‖z‖ < 1) :
    IsAsymptoticallyOrbitallyStable v (range fun t ↦ flowOf v t p) := by
  sorry

end ReturnMap

section Planar

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- 3.5 In a plane: a periodic orbit of a `C¹` field on an open set, through a point where the
field does not vanish, is asymptotically orbitally stable if the integral of the divergence over
one period is negative, and not orbitally stable if it is positive. -/
theorem planar_orbitalStability_of_integral_divergence (hE : Module.finrank ℝ E = 2)
    (U : TopologicalSpace.Opens E) {f : E → E} (hf : ContDiffOn ℝ 1 f U) {T : ℝ} {p : U}
    (hT0 : 0 < T) (hT : (T, p) ∈ flowDomain (fieldOn U f))
    (hper : flowOf (fieldOn U f) T p = p) (hfp : f p ≠ 0) :
    ((∫ t in (0 : ℝ)..T,
        LinearMap.trace ℝ E (fderiv ℝ f ((flowOf (fieldOn U f) t p : U) : E) : E →ₗ[ℝ] E)) < 0 →
      IsAsymptoticallyOrbitallyStable (fieldOn U f)
        (range fun t ↦ flowOf (fieldOn U f) t p)) ∧
    (0 < (∫ t in (0 : ℝ)..T,
        LinearMap.trace ℝ E (fderiv ℝ f ((flowOf (fieldOn U f) t p : U) : E) : E →ₗ[ℝ] E)) →
      ¬ IsOrbitallyStable (fieldOn U f) (range fun t ↦ flowOf (fieldOn U f) t p)) := by
  sorry

end Planar

/-! ## Layer 4: persistence -/

section Persistence

variable {E Λ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup Λ] [NormedSpace ℝ Λ] [FiniteDimensional ℝ Λ]

/-- 4.1 A periodic orbit of `f 0` through a point where `f 0` does not vanish, at which `1` is a
simple root of the characteristic polynomial of the monodromy, persists: for parameters `a` near
`0` there are a periodic point `x a` and a period `T' a`, both `C^n` in `a`, of a periodic
solution of `f a` in `U`. -/
theorem exists_contDiff_periodicOrbit {n : ℕ∞} (hn : 1 ≤ n) (U : TopologicalSpace.Opens E)
    {Λ₀ : Set Λ} (hΛ₀ : IsOpen Λ₀) (h0 : (0 : Λ) ∈ Λ₀) {f : Λ → E → E}
    (hf : ContDiffOn ℝ n (fun q : E × Λ ↦ f q.2 q.1) ((U : Set E) ×ˢ Λ₀)) {T : ℝ} {p : U}
    (hT0 : 0 < T) (hT : (T, p) ∈ flowDomain (fieldOn U (f 0)))
    (hper : flowOf (fieldOn U (f 0)) T p = p) (hfp : f 0 p ≠ 0)
    (hsimple : ¬ (X - 1) ^ 2 ∣
      LinearMap.charpoly (monodromy (fieldOn U (f 0)) T p : E →ₗ[ℝ] E)) :
    ∃ Λ₁ : Set Λ, IsOpen Λ₁ ∧ (0 : Λ) ∈ Λ₁ ∧ Λ₁ ⊆ Λ₀ ∧
      ∃ (x : Λ → E) (T' : Λ → ℝ), ContDiffOn ℝ n x Λ₁ ∧ ContDiffOn ℝ n T' Λ₁ ∧
        x 0 = p ∧ T' 0 = T ∧ ∀ a ∈ Λ₁, 0 < T' a ∧ f a (x a) ≠ 0 ∧
          ∃ γ : ℝ → E, γ 0 = x a ∧ (∀ t, γ t ∈ U ∧ HasDerivAt γ (f a (γ t)) t) ∧
            ∀ t, γ (t + T' a) = γ t := by
  sorry

end Persistence

end TauCetiRoadmap.PeriodicOrbitsAndThePoincareMap
