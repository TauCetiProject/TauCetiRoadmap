module

public import Mathlib
public import TauCeti.Analysis.ODE.DysonSeries
public import TauCeti.Analysis.ODE.GlobalSolution
public import TauCeti.Analysis.ODE.Gronwall
public import TauCeti.Analysis.ODE.LyapunovPerron.Basic

/-!
# Singular perturbation of ordinary differential equations: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other headlines are
targets of the same standing, stated there in prose with their locators or proof routes, and are
not stated here: the initial-layer estimate (§2.2), the invariance of the graph of `−L(ε)` and
the stability of the decoupled fast block (§2.4), repelling slow manifolds (§3.5), the stability
estimate for a dissipative zeroth-order term (§4.1), existence and uniqueness for the boundary
value problem (§4.2), the matching principle (§4.4) and the derivative bounds of every order
(§4.5). All but §4.2 are corollaries of headlines stated here, or (the matching principle) not
a single formal statement. Existence in §4.2 follows from the stability of §4.1 and, for linear
boundary value problems, `TauCeti.exists_hasDerivAt_and_mem_of_disjoint`, which is on Tau Ceti's
main branch and not at the pinned commit.

Conventions, as in the README: the slow variable lies in a finite-dimensional real normed space
`E` and the fast variable in `F`; the vector fields are `f : E × F × ℝ → E` and
`g : E × F × ℝ → F`, with the small parameter as last argument; the singularly perturbed system
`x' = f (x, y, ε)`, `ε y' = g (x, y, ε)` is the field `slowFastField f g ε` on `E × F`, and its
solutions are `IsIntegralCurveOn` curves. Every statement takes `0 < ε`, since `ε⁻¹ = 0` at
`ε = 0`. The stability of a linear map `A : F →L[ℝ] F` is written either as
`Tendsto (fun s => exp (s • A)) atTop (𝓝 0)`, which for matrices is the Hurwitz property of the
LinearSystemsAndControl roadmap (§5.1), or as an explicit bound `‖exp (s • A)‖ ≤ C e^{−γ s}`.
Boundary value problems live on `[0, 1]` with globally defined `C²` solutions and the operator
`bvpOperator`. The implementation namespace is `TauCeti`; the prototypes live in this roadmap's
namespace.
-/

@[expose] public section

noncomputable section

open Filter Topology Set
open scoped ContDiff

namespace TauCetiRoadmap.SingularPerturbationOfODEs

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

/-! ## Definitions -/

/-- The singularly perturbed vector field `(x, y) ↦ (f (x, y, ε), ε⁻¹ • g (x, y, ε))` of the
system `x' = f`, `ε y' = g`. -/
def slowFastField (f : E × F × ℝ → E) (g : E × F × ℝ → F) (ε : ℝ) (p : E × F) : E × F :=
  (f (p.1, p.2, ε), ε⁻¹ • g (p.1, p.2, ε))

/-- The linearization `B x = ∂_y g (x, h x, 0)` of the layer problem at the critical manifold
`y = h x`. -/
def fastJacobian (g : E × F × ℝ → F) (h : E → F) (x : E) : F →L[ℝ] F :=
  fderiv ℝ (fun y => g (x, y, 0)) (h x)

/-- A graph `y = k x` is invariant under the field `v` when every solution starting on it stays
on it, forwards and backwards. -/
def IsInvariantGraph (v : E × F → E × F) (k : E → F) : Prop :=
  ∀ (γ : ℝ → E × F) (a b : ℝ), a ≤ 0 → 0 ≤ b → IsIntegralCurveOn γ (fun _ => v) (Icc a b) →
    (γ 0).2 = k (γ 0).1 → ∀ t ∈ Icc a b, (γ t).2 = k (γ t).1

/-- The first-order correction `h₁ = B⁻¹ (Dh · f − ∂_ε g)` of the slow manifold, all terms at
`(x, h x, 0)`. -/
def slowManifoldCorrection (f : E × F × ℝ → E) (g : E × F × ℝ → F) (h : E → F) (x : E) : F :=
  (fastJacobian g h x).inverse
    (fderiv ℝ h x (f (x, h x, 0)) - deriv (fun e : ℝ => g (x, h x, e)) 0)

/-- The global hypotheses of order `r`: `f`, `g`, `h` are `Cʳ`; `f` and the derivatives of
orders `1` to `r` of `f` and `g` are bounded on the points with `ε ∈ [0, 1]`; `y = h x` is a root
of `g (x, ·, 0)`; and the linearizations `fastJacobian g h x` are uniformly exponentially stable.
Bounds on the derivatives of `h` are not assumed: they follow from `Dh = −B⁻¹ ∂ₓ g`. -/
structure GlobalSlowFastHyp (r : ℕ) (f : E × F × ℝ → E) (g : E × F × ℝ → F) (h : E → F) :
    Prop where
  contDiff_f : ContDiff ℝ r f
  contDiff_g : ContDiff ℝ r g
  contDiff_h : ContDiff ℝ r h
  bdd_f : ∃ M : ℝ, ∀ p : E × F × ℝ, p.2.2 ∈ Icc (0 : ℝ) 1 → ‖f p‖ ≤ M
  bdd_deriv_f : ∀ i : ℕ, 1 ≤ i → i ≤ r → ∃ M : ℝ, ∀ p : E × F × ℝ, p.2.2 ∈ Icc (0 : ℝ) 1 →
    ‖iteratedFDeriv ℝ i f p‖ ≤ M
  bdd_deriv_g : ∀ i : ℕ, 1 ≤ i → i ≤ r → ∃ M : ℝ, ∀ p : E × F × ℝ, p.2.2 ∈ Icc (0 : ℝ) 1 →
    ‖iteratedFDeriv ℝ i g p‖ ≤ M
  root : ∀ x, g (x, h x, 0) = 0
  stable : ∃ C γ : ℝ, 0 < γ ∧ ∀ x, ∀ s : ℝ, 0 ≤ s →
    ‖NormedSpace.exp (s • fastJacobian g h x)‖ ≤ C * Real.exp (-γ * s)

/-- The operator `ε u'' + a u' + b u` of a two-point boundary value problem on `[0, 1]`. -/
def bvpOperator (ε : ℝ) (a b : ℝ → ℝ) (u : ℝ → ℝ) (x : ℝ) : ℝ :=
  ε * iteratedDeriv 2 u x + a x * deriv u x + b x * u x

/-- The outer coefficients of `ε u'' + a u' + b u = f`, `u 1 = β`: `u₀` solves `a u₀' + b u₀ = f`
with `u₀ 1 = β`, and `uₖ₊₁` solves `a u' + b u = −uₖ''` with `u 1 = 0`. -/
def outerCoeff (a b f : ℝ → ℝ) (β : ℝ) : ℕ → ℝ → ℝ
  | 0 => fun x => Real.exp (∫ s in x..1, b s / a s) * β -
      ∫ r in x..1, Real.exp (∫ s in x..r, b s / a s) * (f r / a r)
  | k + 1 => fun x => ∫ r in x..1, Real.exp (∫ s in x..r, b s / a s) *
      (iteratedDeriv 2 (outerCoeff a b f β k) r / a r)

/-! ## Layer 1: linear fast dynamics -/

/-- §1.1: a continuous family of stable linear maps over a compact set is uniformly
exponentially stable. -/
theorem exists_uniform_exp_bound {X : Type*} [TopologicalSpace X] {K : Set X} (hK : IsCompact K)
    {A : X → F →L[ℝ] F} (hA : ContinuousOn A K)
    (hstab : ∀ x ∈ K, Tendsto (fun s : ℝ => NormedSpace.exp (s • A x)) atTop (𝓝 0)) :
    ∃ C γ : ℝ, 0 < γ ∧ ∀ x ∈ K, ∀ s : ℝ, 0 ≤ s →
      ‖NormedSpace.exp (s • A x)‖ ≤ C * Real.exp (-γ * s) := by
  sorry

/-- §1.2: an exponential bound survives a bounded perturbation, with the rate reduced by
`C ‖D‖`. -/
theorem norm_exp_add_le {A D : F →L[ℝ] F} {C γ : ℝ}
    (hA : ∀ s : ℝ, 0 ≤ s → ‖NormedSpace.exp (s • A)‖ ≤ C * Real.exp (-γ * s)) {s : ℝ}
    (hs : 0 ≤ s) :
    ‖NormedSpace.exp (s • (A + D))‖ ≤ C * Real.exp ((-γ + C * ‖D‖) * s) := by
  sorry

/-- §1.3: solutions of a slowly varying fast system `ε z' = A t z + r t` decay at the rate
`γ / ε` up to a forcing term. -/
theorem norm_le_of_slowlyVarying {A : ℝ → F →L[ℝ] F} {r z : ℝ → F} {C γ q ρ ε a b : ℝ}
    (hγ : 0 < γ) (hε : 0 < ε)
    (hA : ∀ t ∈ Icc a b, ∀ s : ℝ, 0 ≤ s →
      ‖NormedSpace.exp (s • A t)‖ ≤ C * Real.exp (-2 * γ * s))
    (hq : ∀ t ∈ Icc a b, ∀ t' ∈ Icc a b, ‖A t - A t'‖ ≤ q * |t - t'|)
    (hsmall : ε * C * q ≤ γ ^ 2 / 2)
    (hr : ContinuousOn r (Icc a b)) (hρ : ∀ t ∈ Icc a b, ‖r t‖ ≤ ρ)
    (hz : ∀ t ∈ Icc a b, HasDerivWithinAt z (ε⁻¹ • (A t (z t) + r t)) (Icc a b) t) :
    ∀ s ∈ Icc a b, ∀ t ∈ Icc s b,
      ‖z t‖ ≤ 2 * C * Real.exp (-γ * (t - s) / ε) * ‖z s‖ + 2 * C * ρ / γ := by
  sorry

/-! ## Layer 2: initial value problems -/

/-- §2.1, Tikhonov's theorem: for small `ε` the solution from `(ξ, η)` exists on `[0, T]`, its
slow component converges uniformly on `[0, T]` to the reduced solution `x₀`, and its fast
component converges uniformly on `[d, T]` to `h ∘ x₀`. -/
theorem tikhonov {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F} {U : Set E}
    {x₀ : ℝ → E} {Y : ℝ → F} {ξ : E} {η : F} {T d : ℝ}
    (hf : ContDiff ℝ 1 f) (hg : ContDiff ℝ 1 g) (hU : IsOpen U) (hh : ContinuousOn h U)
    (hroot : ∀ x ∈ U, g (x, h x, 0) = 0)
    (hstab : ∀ x ∈ U,
      Tendsto (fun s : ℝ => NormedSpace.exp (s • fastJacobian g h x)) atTop (𝓝 0))
    (hx₀ : ∀ t ∈ Icc 0 T, HasDerivWithinAt x₀ (f (x₀ t, h (x₀ t), 0)) (Icc 0 T) t)
    (hx₀U : ∀ t ∈ Icc 0 T, x₀ t ∈ U) (hx₀0 : x₀ 0 = ξ)
    (hY : ∀ τ ∈ Ici (0 : ℝ), HasDerivWithinAt Y (g (ξ, Y τ, 0)) (Ici 0) τ) (hY0 : Y 0 = η)
    (hYlim : Tendsto Y atTop (𝓝 (h ξ))) (hd : 0 < d) :
    (∃ ε₀ > (0 : ℝ), ∀ ε ∈ Ioo 0 ε₀, ∃ γ : ℝ → E × F, γ 0 = (ξ, η) ∧
        IsIntegralCurveOn γ (fun _ => slowFastField f g ε) (Icc 0 T)) ∧
      ∀ δ > (0 : ℝ), ∃ ε₁ > (0 : ℝ), ∀ ε ∈ Ioo 0 ε₁, ∀ γ : ℝ → E × F, γ 0 = (ξ, η) →
        IsIntegralCurveOn γ (fun _ => slowFastField f g ε) (Icc 0 T) →
        (∀ t ∈ Icc 0 T, ‖(γ t).1 - x₀ t‖ ≤ δ) ∧ ∀ t ∈ Icc d T, ‖(γ t).2 - h (x₀ t)‖ ≤ δ := by
  sorry

/-- §2.2: under `C²` data the first-order composite approximation `x₀ t`,
`h (x₀ t) + Y (t / ε) − h ξ` is uniformly `O(ε)` on `[0, T]`. -/
theorem norm_sub_composite_le {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F} {U : Set E}
    {x₀ : ℝ → E} {Y : ℝ → F} {ξ : E} {η : F} {T : ℝ}
    (hf : ContDiff ℝ 2 f) (hg : ContDiff ℝ 2 g) (hU : IsOpen U) (hh : ContinuousOn h U)
    (hroot : ∀ x ∈ U, g (x, h x, 0) = 0)
    (hstab : ∀ x ∈ U,
      Tendsto (fun s : ℝ => NormedSpace.exp (s • fastJacobian g h x)) atTop (𝓝 0))
    (hx₀ : ∀ t ∈ Icc 0 T, HasDerivWithinAt x₀ (f (x₀ t, h (x₀ t), 0)) (Icc 0 T) t)
    (hx₀U : ∀ t ∈ Icc 0 T, x₀ t ∈ U) (hx₀0 : x₀ 0 = ξ)
    (hY : ∀ τ ∈ Ici (0 : ℝ), HasDerivWithinAt Y (g (ξ, Y τ, 0)) (Ici 0) τ) (hY0 : Y 0 = η)
    (hYlim : Tendsto Y atTop (𝓝 (h ξ))) :
    ∃ K ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε ∈ Ioo 0 ε₀, ∀ γ : ℝ → E × F, γ 0 = (ξ, η) →
      IsIntegralCurveOn γ (fun _ => slowFastField f g ε) (Icc 0 T) → ∀ t ∈ Icc 0 T,
        ‖(γ t).1 - x₀ t‖ ≤ K * ε ∧ ‖(γ t).2 - h (x₀ t) - (Y (t / ε) - h ξ)‖ ≤ K * ε := by
  sorry

/-- §2.3, the O'Malley–Vasil'eva expansion: under smooth data, outer terms `aₙ t`, `bₙ t` and
exponentially decaying initial-layer terms `αₙ τ`, `βₙ τ` approximate the solution to
`O(εᵐ⁺¹)` uniformly on `[0, T]`. -/
theorem exists_vasilieva_expansion {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F}
    {U : Set E} {x₀ : ℝ → E} {Y : ℝ → F} {ξ : E} {η : F} {T : ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hU : IsOpen U) (hh : ContinuousOn h U)
    (hroot : ∀ x ∈ U, g (x, h x, 0) = 0)
    (hstab : ∀ x ∈ U,
      Tendsto (fun s : ℝ => NormedSpace.exp (s • fastJacobian g h x)) atTop (𝓝 0))
    (hx₀ : ∀ t ∈ Icc 0 T, HasDerivWithinAt x₀ (f (x₀ t, h (x₀ t), 0)) (Icc 0 T) t)
    (hx₀U : ∀ t ∈ Icc 0 T, x₀ t ∈ U) (hx₀0 : x₀ 0 = ξ)
    (hY : ∀ τ ∈ Ici (0 : ℝ), HasDerivWithinAt Y (g (ξ, Y τ, 0)) (Ici 0) τ) (hY0 : Y 0 = η)
    (hYlim : Tendsto Y atTop (𝓝 (h ξ))) (m : ℕ) :
    ∃ (a : ℕ → ℝ → E) (b : ℕ → ℝ → F) (α : ℕ → ℝ → E) (β : ℕ → ℝ → F) (K c ε₀ : ℝ),
      0 < c ∧ 0 < ε₀ ∧ (∀ t ∈ Icc 0 T, a 0 t = x₀ t ∧ b 0 t = h (x₀ t)) ∧
      (∀ τ ∈ Ici (0 : ℝ), α 0 τ = 0 ∧ β 0 τ = Y τ - h ξ) ∧
      (∀ n ≤ m, ∀ τ ∈ Ici (0 : ℝ), ‖α n τ‖ + ‖β n τ‖ ≤ K * Real.exp (-c * τ)) ∧
      ∀ ε ∈ Ioo 0 ε₀, ∀ γ : ℝ → E × F, γ 0 = (ξ, η) →
        IsIntegralCurveOn γ (fun _ => slowFastField f g ε) (Icc 0 T) → ∀ t ∈ Icc 0 T,
          ‖(γ t).1 - ∑ n ∈ Finset.range (m + 1), ε ^ n • (a n t + α n (t / ε))‖ ≤
              K * ε ^ (m + 1) ∧
            ‖(γ t).2 - ∑ n ∈ Finset.range (m + 1), ε ^ n • (b n t + β n (t / ε))‖ ≤
              K * ε ^ (m + 1) := by
  sorry

/-- §2.4: for `x' = A x + B y`, `ε y' = C x + D y` with `D` invertible, the Riccati equation
`D L − ε L A + ε L B L − C = 0` has a solution near `L 0 = D⁻¹ C` with
`L' 0 = D⁻¹ L₀ (A − B L₀)`. -/
theorem exists_riccati_solution {A : E →L[ℝ] E} {B : F →L[ℝ] E} {C : E →L[ℝ] F}
    {D : F →L[ℝ] F} (hD : IsUnit D) :
    ∃ ε₀ > (0 : ℝ), ∃ L : ℝ → E →L[ℝ] F, L 0 = D.inverse ∘L C ∧
      HasDerivAt L (D.inverse ∘L L 0 ∘L (A - B ∘L L 0)) 0 ∧
      ∀ ε ∈ Ioo (-ε₀) ε₀, D ∘L L ε - ε • (L ε ∘L A) + ε • (L ε ∘L B ∘L L ε) - C = 0 := by
  sorry

/-- §2.4, Chang's transformation: `L` solves the Riccati equation and `H` the equation
`−H (D + ε L B) + ε (A − B L) H − B = 0` near `ε = 0`, both differentiable at `0` with
`L 0 = D⁻¹ C`, `H 0 = −B D⁻¹`; and with `v = y + L x`, `u = x + ε H v` every solution of the
linear system satisfies the decoupled equations `u' = (A − B L) u`, `ε v' = (D + ε L B) v`. -/
theorem chang_decoupling {A : E →L[ℝ] E} {B : F →L[ℝ] E} {C : E →L[ℝ] F} {D : F →L[ℝ] F}
    (hD : IsUnit D) :
    ∃ ε₀ > (0 : ℝ), ∃ (L : ℝ → E →L[ℝ] F) (H : ℝ → F →L[ℝ] E),
      L 0 = D.inverse ∘L C ∧ H 0 = -(B ∘L D.inverse) ∧
      HasDerivAt L (D.inverse ∘L L 0 ∘L (A - B ∘L L 0)) 0 ∧
      HasDerivAt H ((-(H 0 ∘L L 0 ∘L B) + (A - B ∘L L 0) ∘L H 0) ∘L D.inverse) 0 ∧
      (∀ ε ∈ Ioo (-ε₀) ε₀, D ∘L L ε - ε • (L ε ∘L A) + ε • (L ε ∘L B ∘L L ε) - C = 0 ∧
        -(H ε ∘L (D + ε • (L ε ∘L B))) + ε • ((A - B ∘L L ε) ∘L H ε) - B = 0) ∧
      ∀ ε ∈ Ioo 0 ε₀, ∀ (x : ℝ → E) (y : ℝ → F),
        (∀ t, HasDerivAt x (A (x t) + B (y t)) t) →
        (∀ t, HasDerivAt y (ε⁻¹ • (C (x t) + D (y t))) t) → ∀ t,
          HasDerivAt (fun s => x s + ε • H ε (y s + L ε (x s)))
              ((A - B ∘L L ε) (x t + ε • H ε (y t + L ε (x t)))) t ∧
            HasDerivAt (fun s => y s + L ε (x s))
              (ε⁻¹ • (D + ε • (L ε ∘L B)) (y t + L ε (x t))) t := by
  sorry

/-! ## Layer 3: slow manifolds -/

/-- §3.1, the invariance equation: a `C¹` graph is invariant if and only if
`ε Dk(x) f (x, k x, ε) = g (x, k x, ε)` for every `x`. -/
theorem isInvariantGraph_slowFastField_iff {f : E × F × ℝ → E} {g : E × F × ℝ → F}
    {k : E → F} {ε : ℝ} (hf : ContDiff ℝ 1 f) (hg : ContDiff ℝ 1 g) (hk : ContDiff ℝ 1 k)
    (hε : 0 < ε) :
    IsInvariantGraph (slowFastField f g ε) k ↔
      ∀ x, ε • fderiv ℝ k x (f (x, k x, ε)) = g (x, k x, ε) := by
  sorry

/-- §3.2, existence and uniqueness of the slow manifold: under the global hypotheses of order
`2`, for small `ε` there is a continuous invariant graph within `K ε` of `h`, and any two
invariant graphs within `ρ₀` of `h` coincide. -/
theorem exists_slowManifold {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F}
    (hyp : GlobalSlowFastHyp 2 f g h) :
    ∃ ρ₀ > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∃ K : ℝ, ∀ ε ∈ Ioo 0 ε₀,
      (∃ k : E → F, Continuous k ∧ (∀ x, ‖k x - h x‖ ≤ K * ε) ∧
          IsInvariantGraph (slowFastField f g ε) k) ∧
        ∀ k₁ k₂ : E → F, (∀ x, ‖k₁ x - h x‖ ≤ ρ₀) → (∀ x, ‖k₂ x - h x‖ ≤ ρ₀) →
          IsInvariantGraph (slowFastField f g ε) k₁ →
          IsInvariantGraph (slowFastField f g ε) k₂ → k₁ = k₂ := by
  sorry

/-- §3.2, smoothness: under the global hypotheses of order `r + 2`, invariant graphs near `h`
are `Cʳ`. -/
theorem contDiff_of_isInvariantGraph {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F}
    {r : ℕ} (hyp : GlobalSlowFastHyp (r + 2) f g h) :
    ∃ ρ₀ > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∀ ε ∈ Ioo 0 ε₀, ∀ k : E → F,
      (∀ x, ‖k x - h x‖ ≤ ρ₀) → IsInvariantGraph (slowFastField f g ε) k → ContDiff ℝ r k := by
  sorry

/-- §3.3, the first correction: under the global hypotheses of order `4`, invariant graphs near
`h` satisfy `‖k x − h x − ε h₁ x‖ ≤ K ε²`. -/
theorem norm_sub_slowManifoldCorrection_le {f : E × F × ℝ → E} {g : E × F × ℝ → F}
    {h : E → F} (hyp : GlobalSlowFastHyp 4 f g h) :
    ∃ ρ₀ > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∃ K : ℝ, ∀ ε ∈ Ioo 0 ε₀, ∀ k : E → F,
      (∀ x, ‖k x - h x‖ ≤ ρ₀) → IsInvariantGraph (slowFastField f g ε) k →
      ∀ x, ‖k x - h x - ε • slowManifoldCorrection f g h x‖ ≤ K * ε ^ 2 := by
  sorry

/-- §3.3, the expansion to every order, with first coefficients `h` and `h₁`. -/
theorem exists_slowManifold_expansion {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F}
    (hyp : ∀ r, GlobalSlowFastHyp r f g h) (m : ℕ) :
    ∃ hs : ℕ → E → F, hs 0 = h ∧ hs 1 = slowManifoldCorrection f g h ∧
      ∃ ρ₀ > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∃ K : ℝ, ∀ ε ∈ Ioo 0 ε₀, ∀ k : E → F,
        (∀ x, ‖k x - h x‖ ≤ ρ₀) → IsInvariantGraph (slowFastField f g ε) k →
        ∀ x, ‖k x - ∑ n ∈ Finset.range (m + 1), ε ^ n • hs n x‖ ≤ K * ε ^ (m + 1) := by
  sorry

/-- §3.4, attractivity: solutions starting within `2 ρ₀` of an invariant graph `k` near `h`
approach it at the rate `e^{−c t/ε}`. -/
theorem norm_sub_invariantGraph_le {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F}
    (hyp : GlobalSlowFastHyp 2 f g h) :
    ∃ ρ₀ > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∃ N c : ℝ, 0 < c ∧ ∀ ε ∈ Ioo 0 ε₀, ∀ k : E → F,
      (∀ x, ‖k x - h x‖ ≤ ρ₀) → IsInvariantGraph (slowFastField f g ε) k →
      ∀ (T : ℝ) (γ : ℝ → E × F), IsIntegralCurveOn γ (fun _ => slowFastField f g ε) (Icc 0 T) →
        ‖(γ 0).2 - k (γ 0).1‖ ≤ 2 * ρ₀ → ∀ t ∈ Icc 0 T,
          ‖(γ t).2 - k (γ t).1‖ ≤ N * Real.exp (-c * t / ε) * ‖(γ 0).2 - k (γ 0).1‖ := by
  sorry

/-- §3.4, tracking (asymptotic phase): a solution starting within `ρ₀` of an invariant graph `k`
near `h` follows a solution `v` of the reduced flow `v' = f (v, k v, ε)` on the graph, with
errors `ε N e^{−c t/ε} δ` in the slow and `N e^{−c t/ε} δ` in the fast component, `δ` the
initial distance to the graph. -/
theorem exists_tracking {f : E × F × ℝ → E} {g : E × F × ℝ → F} {h : E → F}
    (hyp : GlobalSlowFastHyp 2 f g h) :
    ∃ ρ₀ > (0 : ℝ), ∃ ε₀ > (0 : ℝ), ∃ N c : ℝ, 0 < c ∧ ∀ ε ∈ Ioo 0 ε₀, ∀ k : E → F,
      (∀ x, ‖k x - h x‖ ≤ ρ₀) → IsInvariantGraph (slowFastField f g ε) k →
      ∀ (T : ℝ) (γ : ℝ → E × F), IsIntegralCurveOn γ (fun _ => slowFastField f g ε) (Icc 0 T) →
        ‖(γ 0).2 - k (γ 0).1‖ ≤ ρ₀ →
        ∃ v : ℝ → E, (∀ t ∈ Icc 0 T, HasDerivWithinAt v (f (v t, k (v t), ε)) (Icc 0 T) t) ∧
          ∀ t ∈ Icc 0 T,
            ‖(γ t).1 - v t‖ ≤ ε * N * Real.exp (-c * t / ε) * ‖(γ 0).2 - k (γ 0).1‖ ∧
              ‖(γ t).2 - k (v t)‖ ≤ N * Real.exp (-c * t / ε) * ‖(γ 0).2 - k (γ 0).1‖ := by
  sorry

/-- §3.5, Fenichel's theorem for an attracting critical manifold over a compact set `K`: for
small `ε` there is a `Cʳ` graph within `K₀ ε` of `h` on `K` that satisfies the invariance
equation on `K`. -/
theorem exists_locallyInvariant_slowManifold {f : E × F × ℝ → E} {g : E × F × ℝ → F}
    {h : E → F} {U K : Set E} {r : ℕ} (hr : 1 ≤ r) (hf : ContDiff ℝ (r + 2) f)
    (hg : ContDiff ℝ (r + 2) g) (hU : IsOpen U) (hh : ContDiffOn ℝ (r + 2) h U)
    (hroot : ∀ x ∈ U, g (x, h x, 0) = 0)
    (hstab : ∀ x ∈ U,
      Tendsto (fun s : ℝ => NormedSpace.exp (s • fastJacobian g h x)) atTop (𝓝 0))
    (hK : IsCompact K) (hKU : K ⊆ U) :
    ∃ ε₀ > (0 : ℝ), ∃ K₀ : ℝ, ∀ ε ∈ Ioo 0 ε₀, ∃ k : E → F, ContDiff ℝ r k ∧
      (∀ x ∈ K, ‖k x - h x‖ ≤ K₀ * ε) ∧
      ∀ x ∈ K, ε • fderiv ℝ k x (f (x, k x, ε)) = g (x, k x, ε) := by
  sorry

/-! ## Layer 4: two-point boundary value problems -/

/-- §4.1, the comparison principle: for `b ≤ 0`, `bvpOperator ε a b u ≤ 0` on `[0, 1]` and
nonnegative boundary values imply `u ≥ 0` on `[0, 1]`. -/
theorem nonneg_of_bvpOperator_nonpos {ε : ℝ} {a b u : ℝ → ℝ} (hε : 0 < ε) (ha : Continuous a)
    (hb : Continuous b) (hb0 : ∀ x ∈ Icc (0 : ℝ) 1, b x ≤ 0) (hu : ContDiff ℝ 2 u)
    (hL : ∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u x ≤ 0) (h0 : 0 ≤ u 0) (h1 : 0 ≤ u 1) :
    ∀ x ∈ Icc (0 : ℝ) 1, 0 ≤ u x := by
  sorry

/-- §4.1, stability for a convection term `a ≥ α > 0` and `b ≤ 0`, for every `ε > 0`. -/
theorem abs_le_of_convection {ε α R : ℝ} {a b w : ℝ → ℝ} (hε : 0 < ε) (hα : 0 < α)
    (ha : Continuous a) (hb : Continuous b) (haα : ∀ x ∈ Icc (0 : ℝ) 1, α ≤ a x)
    (hb0 : ∀ x ∈ Icc (0 : ℝ) 1, b x ≤ 0) (hw : ContDiff ℝ 2 w)
    (hR : ∀ x ∈ Icc (0 : ℝ) 1, |bvpOperator ε a b w x| ≤ R) :
    ∀ x ∈ Icc (0 : ℝ) 1, |w x| ≤ max |w 0| |w 1| + R * (1 - x) / α := by
  sorry

/-- §4.1, stability for a convection term `a ≥ α > 0` and any bounded `b`, for
`ε ≤ α² / (2 (B + 1)²)`. -/
theorem abs_le_of_convection_of_small {ε α B R : ℝ} {a b w : ℝ → ℝ} (hε : 0 < ε) (hα : 0 < α)
    (ha : Continuous a) (hb : Continuous b) (haα : ∀ x ∈ Icc (0 : ℝ) 1, α ≤ a x)
    (hbB : ∀ x ∈ Icc (0 : ℝ) 1, |b x| ≤ B) (hsmall : ε ≤ α ^ 2 / (2 * (B + 1) ^ 2))
    (hw : ContDiff ℝ 2 w) (hR : ∀ x ∈ Icc (0 : ℝ) 1, |bvpOperator ε a b w x| ≤ R) :
    ∀ x ∈ Icc (0 : ℝ) 1, |w x| ≤ Real.exp ((B + 1) / α) * (max |w 0| |w 1| + 2 * R) := by
  sorry

/-- §4.3, the elementary layer: for `ε u'' + u' = f` with `|f'| ≤ M`, the composite
`u₀ x + (A₀ − u₀ 0) e^{−x/ε}`, `u₀ x = A₁ − ∫ₓ¹ f`, is within `ε (M + |A₀ − u₀ 0|)` of `u`, for
every `ε > 0`. -/
theorem abs_sub_elementaryComposite_le {ε M A₀ A₁ : ℝ} {f u : ℝ → ℝ} (hε : 0 < ε)
    (hf : ContDiff ℝ 1 f) (hM : ∀ x ∈ Icc (0 : ℝ) 1, |deriv f x| ≤ M) (hu : ContDiff ℝ 2 u)
    (heq : ∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε (fun _ => 1) (fun _ => 0) u x = f x)
    (h0 : u 0 = A₀) (h1 : u 1 = A₁) :
    ∀ x ∈ Icc (0 : ℝ) 1,
      |u x - (A₁ - ∫ s in x..1, f s) - (A₀ - (A₁ - ∫ s in (0 : ℝ)..1, f s)) * Real.exp (-x / ε)| ≤
        ε * (M + |A₀ - (A₁ - ∫ s in (0 : ℝ)..1, f s)|) := by
  sorry

/-- §4.4: the outer coefficients solve their recursion and boundary conditions at `1`. -/
theorem outerCoeff_spec {a b f : ℝ → ℝ} {β : ℝ} (ha : ContDiff ℝ ∞ a) (hb : ContDiff ℝ ∞ b)
    (hf : ContDiff ℝ ∞ f) (hpos : ∀ x ∈ Icc (0 : ℝ) 1, 0 < a x) (k : ℕ) :
    ContDiffOn ℝ ∞ (outerCoeff a b f β k) (Icc 0 1) ∧
      (∀ x ∈ Icc (0 : ℝ) 1, a x * deriv (outerCoeff a b f β k) x + b x * outerCoeff a b f β k x =
        if k = 0 then f x else -iteratedDeriv 2 (outerCoeff a b f β (k - 1)) x) ∧
      outerCoeff a b f β k 1 = if k = 0 then β else 0 := by
  sorry

/-- §4.4: the first-order composite approximation `u₀ x + (A₀ − u₀ 0) e^{−a(0) x/ε}` is uniformly
`O(ε)`. -/
theorem abs_sub_firstOrderComposite_le {α A₀ A₁ : ℝ} {a b f : ℝ → ℝ} (hα : 0 < α)
    (ha : ContDiff ℝ 2 a) (hb : ContDiff ℝ 2 b) (hf : ContDiff ℝ 2 f)
    (haα : ∀ x ∈ Icc (0 : ℝ) 1, α ≤ a x) :
    ∃ K ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε ∈ Ioo 0 ε₀, ∀ u : ℝ → ℝ, ContDiff ℝ 2 u →
      (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u x = f x) → u 0 = A₀ → u 1 = A₁ →
      ∀ x ∈ Icc (0 : ℝ) 1, |u x - outerCoeff a b f A₁ 0 x -
        (A₀ - outerCoeff a b f A₁ 0 0) * Real.exp (-(a 0) * x / ε)| ≤ K * ε := by
  sorry

/-- §4.4, the matched expansion: outer coefficients `outerCoeff a b f A₁ k x` and exponentially
decaying inner terms `v k (x / ε)` approximate the solution to `O(εᵐ⁺¹)`. -/
theorem exists_matched_expansion {α A₀ A₁ : ℝ} {a b f : ℝ → ℝ} (hα : 0 < α)
    (ha : ContDiff ℝ ∞ a) (hb : ContDiff ℝ ∞ b) (hf : ContDiff ℝ ∞ f)
    (haα : ∀ x ∈ Icc (0 : ℝ) 1, α ≤ a x) (m : ℕ) :
    ∃ v : ℕ → ℝ → ℝ, ∃ K ε₀ : ℝ, 0 < ε₀ ∧
      (∀ ξ, v 0 ξ = (A₀ - outerCoeff a b f A₁ 0 0) * Real.exp (-(a 0) * ξ)) ∧
      (∀ k ≤ m, ∀ ξ ∈ Ici (0 : ℝ), |v k ξ| ≤ K * Real.exp (-(α / 2) * ξ)) ∧
      ∀ ε ∈ Ioo 0 ε₀, ∀ u : ℝ → ℝ, ContDiff ℝ 2 u →
        (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u x = f x) → u 0 = A₀ → u 1 = A₁ →
        ∀ x ∈ Icc (0 : ℝ) 1,
          |u x - ∑ k ∈ Finset.range (m + 1), ε ^ k * (outerCoeff a b f A₁ k x + v k (x / ε))| ≤
            K * ε ^ (m + 1) := by
  sorry

/-- §4.5, the Kellogg–Tsan bounds for the first and second derivatives under `C²` data. -/
theorem abs_deriv_le_kelloggTsan {α A₀ A₁ : ℝ} {a b f : ℝ → ℝ} (hα : 0 < α)
    (ha : ContDiff ℝ 2 a) (hb : ContDiff ℝ 2 b) (hf : ContDiff ℝ 2 f)
    (haα : ∀ x ∈ Icc (0 : ℝ) 1, α < a x) :
    ∃ K ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε ∈ Ioo 0 ε₀, ∀ u : ℝ → ℝ, ContDiff ℝ 2 u →
      (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u x = f x) → u 0 = A₀ → u 1 = A₁ →
      ∀ x ∈ Icc (0 : ℝ) 1, |deriv u x| ≤ K * (1 + ε⁻¹ * Real.exp (-α * x / ε)) ∧
        |iteratedDeriv 2 u x| ≤ K * (1 + ε⁻¹ ^ 2 * Real.exp (-α * x / ε)) := by
  sorry

/-- §4.5, the S-decomposition: `u = S + E` on `[0, 1]` with a smooth part `S` solving the
equation and a layer part `E` in the kernel, `|S⁽ˡ⁾| ≤ K` and `|E⁽ˡ⁾| ≤ K ε⁻ˡ e^{−α x/ε}` for
`l ≤ q`. -/
theorem exists_sDecomposition {α A₀ A₁ : ℝ} {a b f : ℝ → ℝ} (hα : 0 < α)
    (ha : ContDiff ℝ ∞ a) (hb : ContDiff ℝ ∞ b) (hf : ContDiff ℝ ∞ f)
    (haα : ∀ x ∈ Icc (0 : ℝ) 1, α < a x) (q : ℕ) :
    ∃ K ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε ∈ Ioo 0 ε₀, ∀ u : ℝ → ℝ, ContDiff ℝ 2 u →
      (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u x = f x) → u 0 = A₀ → u 1 = A₁ →
      ∃ S Eₗ : ℝ → ℝ, ContDiff ℝ ∞ S ∧ ContDiff ℝ ∞ Eₗ ∧
        (∀ x ∈ Icc (0 : ℝ) 1, u x = S x + Eₗ x) ∧
        (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b S x = f x ∧ bvpOperator ε a b Eₗ x = 0) ∧
        ∀ l ≤ q, ∀ x ∈ Icc (0 : ℝ) 1, |iteratedDeriv l S x| ≤ K ∧
          |iteratedDeriv l Eₗ x| ≤ K * ε⁻¹ ^ l * Real.exp (-α * x / ε) := by
  sorry

/-! ## Checks -/

/-- Check of `slowManifoldCorrection` (Kuehn, Example 3.1.6): for `x' = −x`, `ε y' = x² − y`
the correction of `h x = x²` is `2 x²`. -/
theorem slowManifoldCorrection_kuehn (x : ℝ) :
    slowManifoldCorrection (fun p : ℝ × ℝ × ℝ => -p.1) (fun p => p.1 ^ 2 - p.2.1)
      (fun x => x ^ 2) x = 2 * x ^ 2 := by
  sorry

/-- Check of `IsInvariantGraph` (Kuehn, Example 3.1.6): `y = x² / (1 − 2ε)` is invariant. -/
theorem isInvariantGraph_kuehn {ε : ℝ} (hε : 0 < ε) (hε' : ε < 1 / 2) :
    IsInvariantGraph (slowFastField (fun p : ℝ × ℝ × ℝ => -p.1) (fun p => p.1 ^ 2 - p.2.1) ε)
      (fun x => x ^ 2 / (1 - 2 * ε)) := by
  sorry

/-- Check of `IsInvariantGraph`, negative control: the critical manifold `y = x²` is not
invariant for `ε > 0`. -/
theorem not_isInvariantGraph_kuehn_critical {ε : ℝ} (hε : 0 < ε) :
    ¬ IsInvariantGraph
      (slowFastField (fun p : ℝ × ℝ × ℝ => -p.1) (fun p => p.1 ^ 2 - p.2.1) ε)
      (fun x => x ^ 2) := by
  sorry

/-- Check of `outerCoeff` (Holmes, §2.2): for `ε u'' + 2 u' + 2 u = 0`, `u 1 = 1`, the first
outer coefficient is `e^{1−x}`. -/
theorem outerCoeff_holmes (x : ℝ) :
    outerCoeff (fun _ => 2) (fun _ => 2) (fun _ => 0) 1 0 x = Real.exp (1 - x) := by
  sorry

/-- Check of `bvpOperator`: the layer function `e^{−x/ε}` is in the kernel of `ε u'' + u'`. -/
theorem bvpOperator_layer {ε : ℝ} (hε : 0 < ε) (x : ℝ) :
    bvpOperator ε (fun _ => 1) (fun _ => 0) (fun x => Real.exp (-x / ε)) x = 0 := by
  sorry

/-! ## Route tools from Tau Ceti and Mathlib -/

#check @TauCeti.dysonSeriesLeft
#check @TauCeti.hasDerivAt_dysonSeriesLeft_apply
#check @TauCeti.le_mul_exp_of_le_add_mul_integral
#check @ODE.globalSolution
#check @ODE.hasDerivAt_globalSolution
#check @ContinuousLinearMap.lyapunovPerronSolution
#check @ContinuousLinearMap.isIntegralCurveOn_lyapunovPerronSolution
#check @IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt
#check @ODE_solution_unique_of_mem_Icc
#check @dist_le_of_approx_trajectories_ODE
#check @HasStrictFDerivAt.implicitFunction
#check @ContinuousLinearMap.inverse
#check @NormedSpace.exp_add_of_commute
#check @IsLocalMin.deriv_eq_zero
#check @Set.IccExtend
#check @ContinuousLinearMap.norm_le_of_isIntegralCurveOn_of_bounded
#check @hasDerivAt_exp_smul_const
#check @exists_contDiff_tsupport_subset

end TauCetiRoadmap.SingularPerturbationOfODEs
