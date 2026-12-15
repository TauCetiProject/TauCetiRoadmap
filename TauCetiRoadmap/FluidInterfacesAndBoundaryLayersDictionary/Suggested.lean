module

public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
public import Mathlib.Analysis.Fourier.FourierTransform
public import Mathlib.Analysis.InnerProductSpace.LinearPMap
public import Mathlib.Analysis.InnerProductSpace.TwoDim
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import TauCeti.Analysis.Distribution.TestFunction.Divergence
public import TauCeti.Analysis.Distribution.TestFunction.Lp
public import TauCeti.Analysis.InnerProductSpace.HilbertSchmidt.Inner
public import TauCeti.Analysis.PDE.Incompressible.Density
public import TauCeti.Analysis.PDE.Incompressible.Sobolev
public import TauCeti.Analysis.PDE.Incompressible.Solenoidal
public import TauCeti.Analysis.PDE.Incompressible.StokesSemigroup
public import TauCeti.Analysis.Sobolev.LipschitzDomain.Basic
public import TauCeti.Topology.Algebra.Module.LinearPMap.Resolvent.Basic

/-!
# Fluid interfaces and boundary layers, a dictionary: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, with proofs left as `sorry`, and only the
definitions those statements need.

The roadmap is a dictionary: most of its sections define the objects in which research on
incompressible flow at walls and interfaces states its theorems, and it states no theorem of the
papers it cites. Its headline theorems are the four results below, each statable at the pins.

* Layer 1 (§1.2): on a bounded Lipschitz domain and for `1 < p < ∞`, the closure of the
  solenoidal test fields in `Lᵖ(Ω)` is the subspace of fields satisfying the no-penetration
  condition.
* Layer 2 (§2.4): on every open set the L² Stokes operator with no-slip condition, the operator of
  the Dirichlet form on the closure of the solenoidal test fields in `W^(1,2)`, is self-adjoint and
  nonpositive with every positive real in its resolvent set; on the whole space it is the generator
  of Tau Ceti's Stokes semigroup at unit viscosity.
* Layer 4 (§4.1): for `0 ≤ α < 1/2` and a real Schwartz function on an oriented Euclidean plane, the
  generalized SQG velocity given by its Fourier symbol is the kernel integral with the constant
  `C_α = 4^α Γ(1 + α) / (2π Γ(1 − α))`; at `α = 0` this is the Biot–Savart law.
* Layer 7 (§7.3): the Blasius similarity field of a `C³` function is divergence-free and solves
  the stationary Prandtl equations with constant pressure exactly when `f‴ + f f″/2 = 0` on
  `(0, ∞)`.

Layers 3, 5 and 6 (interfaces, free boundaries, steady free-surface flows) define their objects
and test them by Checks; the computed normalisations there (the Taylor coefficient of still water,
the pressure of a resting drop, the Bernoulli constant of a laminar flow) are README Checks, not
headline theorems. The L^∞ resolvent estimates and analytic semigroups of Geng–Shen are remarks of
the README, not statements of this roadmap.

Not statable at the pins: the Stokes operator over `ℂ`, which the README defines on the
complexification of the real spaces. Tau Ceti's solenoidal test fields, `L^p_σ` and solenoidal
Sobolev spaces are real-linear only, and the pins have no complexification of them, so §2.4 is
stated for the real operator.
-/

@[expose] public section

open MeasureTheory TopologicalSpace Real
open scoped ENNReal Distributions InnerProductSpace FourierTransform SchwartzMap

namespace TauCetiRoadmap.FluidInterfacesAndBoundaryLayersDictionary

/-! ## Layer 1: walls and the regions they bound -/

section Walls

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The closure of the solenoidal test fields of an open set `Ω` in `Lᵖ(ν; E)`, for a measure `ν`
on `E` finite on compact sets and `1 ≤ p ≤ ∞`. For `ν` the restriction of Lebesgue measure to `Ω`
and `p < ∞` this is the space `L^p_σ(Ω)`, and for `p = ∞` the space `C_(0,σ)(Ω)`; for `ν` Lebesgue
measure on `E` it is the image under extension by zero of `L^p_σ(Ω)` for `p < ∞` and of
`C_(0,σ)(Ω)` for `p = ∞`. -/
noncomputable abbrev solenoidalClosure (ν : Measure E) [IsFiniteMeasureOnCompacts ν]
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (Ω : Opens E) : Submodule ℝ (Lp E p ν) :=
  ((TestFunction.solenoidalSubmodule Ω).map
    (TestFunction.ambientToLp ℝ p ν : 𝓓(Ω, E) →L[ℝ] Lp E p ν).toLinearMap).topologicalClosure

/-- **Solenoidal fields on a Lipschitz domain.** On a bounded Lipschitz domain `Ω` and for
`1 < p < ∞`, the closure of the solenoidal test fields in `Lᵖ(Ω)` is the space of `Lᵖ` fields on
`Ω` satisfying the no-penetration condition `∫_Ω u · ∇φ = 0` for every test function `φ` on the
whole space. Both spaces split over the finitely many connected components of `Ω`, whose closures
are disjoint, so the route treats a connected `Ω`: the density of solenoidal test fields in the
divergence-free part of `W^(1,p)_0(Ω)` by Bogovskiĭ's operator, then de Rham's theorem and the
extension operator of a Lipschitz domain. -/
theorem solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain
    {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (hp₁ : 1 < p) (hp : p ≠ ∞) {Ω : Opens E} (hbdd : Bornology.IsBounded (Ω : Set E))
    (hLip : (Ω : Set E).IsLipschitzDomain E') :
    solenoidalClosure (volume.restrict (Ω : Set E)) p Ω =
      (TauCeti.solenoidalLp E p (volume.restrict (Ω : Set E))).toSubmodule := by
  sorry

end Walls

/-! ## Layer 2: flows bounded by walls -/

section Stokes

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The form domain `V(Ω)` of the Stokes operator of an open set `Ω`: the closure, in the
solenoidal Sobolev space `H¹_σ(E)` of the whole space, of the solenoidal test fields of `Ω`
extended by zero. Extension by zero preserves the `W^(1,2)` norm of a test field, so this is the
closure of the solenoidal test fields in `W^(1,2)_0(Ω; E)`. -/
noncomputable def stokesFormSpace (Ω : Opens E) :
    Submodule ℝ (TauCeti.SolenoidalW1p E 2 (volume : Measure E)) :=
  (Submodule.span ℝ {v : TauCeti.SolenoidalW1p E 2 (volume : Measure E) |
    ∃ φ ∈ TestFunction.solenoidalSubmodule Ω,
      v.IsTestField (TestFunction.monoCLM ℝ φ : 𝓓((⊤ : Opens E), E))}).topologicalClosure

/-- The Dirichlet form `q(u, v) = ∫ ∇u : ∇v` of the solenoidal Sobolev space `H¹_σ(E)`, the
integral of the Hilbert–Schmidt inner product of the weak derivatives. -/
noncomputable def dirichletForm (u v : TauCeti.SolenoidalW1p E 2 (volume : Measure E)) : ℝ :=
  ∫ x, (TauCeti.SolenoidalW1p.weakFDerivL E 2 volume u x).hilbertSchmidtInner
    (TauCeti.SolenoidalW1p.weakFDerivL E 2 volume v x)

/-- The graph of the L² Stokes operator `A = PΔ` of an open set `Ω`, with no-slip condition:
`Au = f` when `u` is the field of some `w ∈ V(Ω)` with `∫ ∇w : ∇v = -⟪f, v⟫` for every
`v ∈ V(Ω)`. Fields on `Ω` are identified with their extensions by zero. -/
def IsStokesPair (Ω : Opens E) (u f : Lp E 2 (volume : Measure E)) : Prop :=
  ∃ w ∈ stokesFormSpace Ω,
    (TauCeti.SolenoidalW1p.toLpL E 2 volume w : Lp E 2 (volume : Measure E)) = u ∧
      ∀ v ∈ stokesFormSpace Ω, dirichletForm w v =
        -⟪f, (TauCeti.SolenoidalW1p.toLpL E 2 volume v : Lp E 2 (volume : Measure E))⟫_ℝ

/-- **The Stokes operator on an open set.** For every open set `Ω`, there is an operator `A` on
`L²_σ(Ω)` whose graph is the Stokes graph `IsStokesPair Ω`; it is self-adjoint and nonpositive,
and every real `t > 0` lies in its resolvent set, `(t - A)⁻¹ F` being the unique field of some
`u ∈ V(Ω)` with `t ⟪u, v⟫ + ∫ ∇u : ∇v = ⟪F, v⟫` for every `v ∈ V(Ω)`. No regularity of `Ω` is
assumed. It is minus the operator of the closed form `q` along the inclusion `V(Ω) → L²_σ(Ω)`
(Tau Ceti `ContinuousLinearMap.closedFormOperator`); its resolvent solves the Stokes resolvent
problem of Geng–Shen, (1.1)–(1.3), in weak form. -/
theorem exists_isSelfAdjoint_stokesOperator (Ω : Opens E) :
    ∃ A : solenoidalClosure volume 2 Ω →ₗ.[ℝ] solenoidalClosure volume 2 Ω,
      IsSelfAdjoint A ∧
        (∀ u f : solenoidalClosure volume 2 Ω,
          (u, f) ∈ A.graph ↔ IsStokesPair Ω (u : Lp E 2 volume) (f : Lp E 2 volume)) ∧
        (∀ x : A.domain, ⟪A x, (x : solenoidalClosure volume 2 Ω)⟫_ℝ ≤ 0) ∧
        ∀ t : ℝ, 0 < t → t ∈ A.resolventSet := by
  sorry

/-- **The Stokes operator of the whole space.** On `Ω = E` the L² Stokes operator is the generator
of the whole-space Stokes semigroup at unit viscosity (`TauCeti.stokesSemigroup`, generator `Δ` on
`H²_σ(E)`): for `u, f ∈ L²_σ(E)`, `(u, f)` is a Stokes pair exactly when it lies in the graph of
that generator. -/
theorem isStokesPair_top_iff_mem_graph_generator_stokesSemigroup
    {u f : (TauCeti.solenoidalLp E 2 (volume : Measure E)).toSubmodule} :
    IsStokesPair ⊤ (u : Lp E 2 volume) (f : Lp E 2 volume) ↔
      (u, f) ∈ (TauCeti.stokesSemigroup E (p := 2) ENNReal.ofNat_ne_top 1).generator.graph := by
  sorry

end Stokes

/-! ## Layer 4: active scalars and patches -/

section GSQG

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  [Fact (Module.finrank ℝ F = 2)] [MeasurableSpace F] [BorelSpace F]

/-- The constant `C_α = 4^α Γ(1 + α) / (2π Γ(1 − α))` of the generalized SQG kernel law. -/
noncomputable def gsqgConstant (α : ℝ) : ℝ :=
  4 ^ α * Real.Gamma (1 + α) / (2 * π * Real.Gamma (1 - α))

/-- The generalized SQG kernel law on an oriented Euclidean plane:
`u(x) = C_α ∫ θ(y) |x − y|^(−2−2α) (x − y)^⊥ dy`, with `(·)^⊥` the rotation by a right angle of the
orientation. -/
noncomputable def gsqgKernelVelocity (o : Orientation ℝ F (Fin 2)) (α : ℝ) (θ : F → ℝ) (x : F) :
    F :=
  gsqgConstant α • ∫ y, (θ y * ‖x - y‖ ^ (-2 - 2 * α)) • o.rightAngleRotation (x - y)

/-- **The generalized SQG kernel.** For `0 ≤ α < 1/2` and a real Schwartz function `θ` on an
oriented Euclidean plane, the velocity `u = −∇^⊥(−Δ)^(−1+α) θ`, defined by its Fourier symbol
`ξ ↦ −2πi Jξ (2π|ξ|)^(−2+2α)` with `J` the rotation by a right angle, is the kernel law with the
constant `C_α`: each component `⟪u(x), w⟫` is the inverse Fourier transform of the symbol's `w`
component times `θ̂`. For `α > 0` the route is the Fourier transform of the Riesz kernel
`|x|^(−2α)` (Zlatoš 2023, (1.3), drops the constant); the case `α = 0`, the Biot–Savart law, follows
by letting `α → 0⁺` on both sides with dominated convergence. -/
theorem inner_gsqgKernelVelocity_eq_fourierInv (o : Orientation ℝ F (Fin 2)) {α : ℝ}
    (hα₀ : 0 ≤ α) (hα₁ : α < 1 / 2) (θ : 𝓢(F, ℝ)) (x w : F) :
    ((⟪gsqgKernelVelocity o α θ x, w⟫_ℝ : ℝ) : ℂ) =
      𝓕⁻ (fun ξ : F => ((-2 * π * ⟪o.rightAngleRotation ξ, w⟫_ℝ *
          (2 * π * ‖ξ‖) ^ (-2 + 2 * α) : ℝ) : ℂ) * Complex.I *
        𝓕 (fun y : F => (θ y : ℂ)) ξ) x := by
  sorry

end GSQG

/-! ## Layer 7: boundary layers -/

section Prandtl

/-- Classical solutions of the stationary two-dimensional Prandtl equations with viscosity `ν` and
outer pressure gradient `dpE = ∂ₓ p_E` on an open set `D` of points `(x, y)`: the velocity
`w = (U, V)` is continuously differentiable on `D`, `∂_y² U` exists and is continuous on `D`, and
`U ∂ₓU + V ∂_yU − ν ∂_y²U = −dpE(x)` and `∂ₓU + ∂_yV = 0` hold at every point of `D`. -/
def IsStationaryPrandtlSolution (ν : ℝ) (dpE : ℝ → ℝ) (D : Set (ℝ × ℝ))
    (w : ℝ × ℝ → ℝ × ℝ) : Prop :=
  IsOpen D ∧ ContDiffOn ℝ 1 w D ∧
    ContinuousOn (fun z : ℝ × ℝ => deriv (fun y => deriv (fun y' => (w (z.1, y')).1) y) z.2) D ∧
    ∀ z ∈ D,
      DifferentiableAt ℝ (fun y => deriv (fun y' => (w (z.1, y')).1) y) z.2 ∧
      (w z).1 * deriv (fun x => (w (x, z.2)).1) z.1 +
          (w z).2 * deriv (fun y => (w (z.1, y)).1) z.2 -
          ν * deriv (fun y => deriv (fun y' => (w (z.1, y')).1) y) z.2 = -dpE z.1 ∧
      deriv (fun x => (w (x, z.2)).1) z.1 + deriv (fun y => (w (z.1, y)).2) z.2 = 0

/-- The Blasius similarity variable `z = y √(U∞ / (ν (x + x₀)))` of a uniform outer flow `U∞`,
viscosity `ν` and shift `x₀`. -/
noncomputable def blasiusVariable (Uinf ν x₀ : ℝ) (z : ℝ × ℝ) : ℝ :=
  z.2 * Real.sqrt (Uinf / (ν * (z.1 + x₀)))

/-- The Blasius similarity field of a function `f`: `U = U∞ f′(z)` and
`V = ½ √(ν U∞ / (x + x₀)) (z f′(z) − f(z))`, with `z` the Blasius variable. -/
noncomputable def blasiusProfile (Uinf ν x₀ : ℝ) (f : ℝ → ℝ) (z : ℝ × ℝ) : ℝ × ℝ :=
  (Uinf * deriv f (blasiusVariable Uinf ν x₀ z),
    Real.sqrt (ν * Uinf / (z.1 + x₀)) / 2 *
      (blasiusVariable Uinf ν x₀ z * deriv f (blasiusVariable Uinf ν x₀ z) -
        f (blasiusVariable Uinf ν x₀ z)))

/-- **The Blasius profile.** Let `U∞, ν > 0`, `x₀ ∈ ℝ` and `f` of class `C³`. On
`{x > −x₀, y > 0}` the Blasius similarity field of `f` is divergence-free, and it is a classical
solution of the stationary Prandtl equations with constant pressure exactly when
`f‴ + f f″/2 = 0` on `(0, ∞)`. Iyer–Masmoudi (2020), (1.21)–(1.23), print the variable
`z = y/√(x + x₀)` with `V = (z f′ − f)/√(x + x₀)`, a combination that is not divergence-free. -/
theorem blasiusProfile_spec {Uinf ν x₀ : ℝ} (hU : 0 < Uinf) (hν : 0 < ν) {f : ℝ → ℝ}
    (hf : ContDiff ℝ 3 f) :
    (∀ z : ℝ × ℝ, -x₀ < z.1 → 0 < z.2 →
      deriv (fun x => (blasiusProfile Uinf ν x₀ f (x, z.2)).1) z.1 +
        deriv (fun y => (blasiusProfile Uinf ν x₀ f (z.1, y)).2) z.2 = 0) ∧
    (IsStationaryPrandtlSolution ν 0 {z | -x₀ < z.1 ∧ 0 < z.2} (blasiusProfile Uinf ν x₀ f) ↔
      ∀ η, 0 < η → iteratedDeriv 3 f η + f η * iteratedDeriv 2 f η / 2 = 0) := by
  sorry

end Prandtl

end TauCetiRoadmap.FluidInterfacesAndBoundaryLayersDictionary
