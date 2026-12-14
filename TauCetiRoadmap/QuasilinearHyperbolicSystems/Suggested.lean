module

public import Mathlib
public import TauCeti.Analysis.Calculus.CoordinateDeriv
public import TauCeti.Analysis.PDE.SymmetricHyperbolic.Quasilinear
public import TauCeti.Analysis.PDE.CompressibleEuler.Solution
public import TauCeti.Analysis.PDE.Incompressible.EulerHsSolution
public import TauCeti.Analysis.Sobolev.BesselPotential.Inclusion
public import TauCeti.Analysis.Sobolev.BesselPotential.KatoPonce
public import TauCeti.Analysis.Sobolev.BesselPotential.TameProduct
public import TauCeti.Analysis.Sobolev.BesselPotential.Algebra
public import TauCeti.Analysis.Sobolev.BesselPotential.Friedrichs
public import TauCeti.Analysis.Sobolev.BesselPotential.CompactEmbedding
public import TauCeti.Analysis.Semigroups.Generator
public import TauCeti.Analysis.Semigroups.Generation.LumerPhillips

/-!
# Quasilinear hyperbolic systems: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that its definitions can state, against the pinned
Mathlib and Tau Ceti, with `sorry` proofs and the definitions they need. These are suggested forms;
the README's other statements are targets of the same standing, stated in prose.

Conventions (README, Conventions).
- Space is `CoordinateSpace n = EuclideanSpace ℝ (Fin n)` (Tau Ceti), and space-time is
  `ℝ × CoordinateSpace n` with `t` first.
- `Hˢ` is Mathlib's `BesselPotentialSpace (CoordinateSpace n) (EuclideanSpace ℂ (Fin N)) s 2`. A
  real field `W : ℝⁿ → ℝᴺ` has `Hˢ` norm at most `M` (`HsBound s W M`, for `s ≥ 0`) when its
  complexification is almost everywhere equal to an element of `Hˢ` of norm at most `M`, read
  through Tau Ceti's `BesselPotentialSpace.inclusionLp`. `HsPath s W T` says that `t ↦ W(t, ·)` is
  continuous from `[0, T]` into `Hˢ` in the same sense.
- A quasilinear symmetric hyperbolic system is Tau Ceti's `QuasilinearSystem n N`, and a classical
  solution on a space-time set is `QuasilinearSystem.IsClassicalSolution`.
- The Euler equations are Tau Ceti's `EquationOfState.IsSolution`, for a barotropic law through
  `BarotropicEquationOfState.toEquationOfState`; a state is `(ρ, v, s)` with entropy `s`.

Stated here: Kato's quasilinear theorem (§1.2); local existence and uniqueness in `Hˢ` (§3.2);
continuous dependence and the continuation criterion (§3.3); the failure of uniform continuity
(§3.4); the incompressible limit (§4.3); the Euler equations at real order (§5.2); Sideris' theorem
(§6.3).

Partial forms. These declarations state part of their section; the rest of the section is stated
in the README only.
- §1.2: `kato_quasilinear` states existence and uniqueness with continuity into `Y`, and states
  (A2) through the semigroups: `Q` conjugates the semigroup of `A(t, y)` to that of
  `A(t, y) + B(t, y)`. The dependence of the time on the data, the Lipschitz dependence in `X` and
  continuation are stated in the README only.
- §3.2: `localWellPosedness` is existence, the bound and uniqueness, with the continuity into `Hˢ`
  that §3.3 proves. The compact set `K′` of values, `U − Ū ∈ C([0, T]; H^{s″})` for `s″ < s`,
  persistence and domains of dependence are stated in the README only.
- §3.3: `tendsto_of_tendsto_data` is continuous dependence for classical solutions on a time given
  by `M`, `K` and the system, and `exists_extension_of_integral_lt_top` is continuation.
  `∂ₜU ∈ C([0, T]; H^{s−1})` and continuity in `H^{s′}` under persistence are stated in the README
  only.
- §3.4: `not_uniformContinuous` exhibits the pairs of solutions; that they are the solutions of
  §3.2 is its uniqueness statement.
- §4.3: `tendsto_incompressible` takes prepared data `(ρ̄, v₀)` and omits derivatives from the
  convergence; §5.2: `euler_localWellPosedness` is the barotropic system without continuous
  dependence and continuation. The rest of both sections is stated in the README only.
- §6.3: `sideris_not_exists_global` takes data with zero entropy.

Stated in the README only, each for the reason given:
- §1.1 and §1.3: the linearized evolution families and the data-to-solution map are statements
  about the families of LinearHyperbolicCauchyProblems Layer 12, which this file does not import;
- Layer 2: matrix-valued Fourier multipliers, commutators and paraproducts are not defined here;
- §3.1 and §3.5: not chosen as headlines; they can be stated in the form of `localWellPosedness`;
- §§4.1–4.2 and §4.4: the Euler case of §§4.1–4.2 appears, for prepared data, only as the
  existence clause of `tendsto_incompressible`; the general family `ε ↦ QuasilinearSystem n N`, and
  §4.4's space-time `L⁴` norms and Leray projection of the compressible velocity, are not stated;
- §5.1 and §5.3: Friedrichs symmetrizable systems, entropies of conservation laws and the MHD
  equations are not defined in the pinned library;
- Layer 6's §§6.1–6.2: the change of unknown and the virial identity need the moments of a
  solution, not defined here;
- Layers 7–10: second-order systems, Lorentzian metrics, stored energies and the relativistic Euler
  equations are not defined here.

Suggested home: `TauCeti/Analysis/PDE/SymmetricHyperbolic/`, with Layer 1 in
`TauCeti/Analysis/Semigroups/`, Layer 2 in `TauCeti/Analysis/Sobolev/BesselPotential/`, Layers 4–6
in `TauCeti/Analysis/PDE/CompressibleEuler/` and Layers 7–10 in a folder
`TauCeti/Analysis/PDE/SecondOrderHyperbolic/`.

The `#check` lines at the end name the Tau Ceti and Mathlib declarations of the README's
contracts.
-/

@[expose] public section

noncomputable section

open MeasureTheory Set Metric Filter Function TauCeti
open scoped ContDiff Topology InnerProductSpace ENNReal NNReal BesselPotentialSpace

namespace TauCetiRoadmap.QuasilinearHyperbolicSystems

/-! ### Conventions -/

/-- The complexification `v + 0i` of a real vector. -/
def toComplex {N : ℕ} (v : EuclideanSpace ℝ (Fin N)) : EuclideanSpace ℂ (Fin N) :=
  WithLp.toLp 2 fun i ↦ (v.ofLp i : ℂ)

/-- `W` lies in `Hˢ`, `s ≥ 0`, with norm at most `M`: its complexification is almost everywhere
equal to an element of `Hˢ` of norm at most `M`. -/
def HsBound {n N : ℕ} (s : ℝ) (W : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N))
    (M : ℝ) : Prop :=
  ∃ (hs : 0 ≤ s) (w : H^{s}(EuclideanSpace ℝ (Fin n), EuclideanSpace ℂ (Fin N))),
    ‖w‖ ≤ M ∧ ∀ᵐ x, BesselPotentialSpace.inclusionLp hs w x = toComplex (W x)

/-- `t ↦ W(t, ·)` is continuous from `[0, T]` into `Hˢ`, `s ≥ 0`. -/
def HsPath {n N : ℕ} (s : ℝ)
    (W : ℝ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N)) (T : ℝ) : Prop :=
  ∃ (hs : 0 ≤ s) (w : ℝ → H^{s}(EuclideanSpace ℝ (Fin n), EuclideanSpace ℂ (Fin N))),
    ContinuousOn w (Icc 0 T) ∧
      ∀ t ∈ Icc 0 T, ∀ᵐ x, BesselPotentialSpace.inclusionLp hs (w t) x = toComplex (W t x)

/-! ### Layer 1: Kato's theorem -/

/-- **§1.2, Kato's theorem for quasilinear evolution equations.** `ι : Y → X` is a dense
injection, `Y` is reflexive and separable, closed balls of `Y` are closed in `X`, and `S t y` is
the semigroup generated by `A(t, y)`, which agrees with `AY t y` on `Y`. Along every path `v` in the
closed ball of radius `r` about `y₀` that is `L`-Lipschitz into `X`, the semigroups are stable on
`X`, with constants depending on `L` (A1). The isomorphism `Q : Y → X` conjugates `S t y` to the
semigroup `SB t y` generated by `A(t, y) + B(t, y)`, with `B` bounded, Lipschitz in `y` and strongly
continuous in `t` (A2). `AY` is Lipschitz in `y` for the norm of `X` (A3), and `f` is bounded in `Y`
and Lipschitz into `X` (f). Then data in the open ball have a unique solution on some `[0, T′]`,
continuous into `Y` and differentiable into `X`. -/
theorem kato_quasilinear {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y] [TopologicalSpace.SeparableSpace Y]
    (hrefl : Surjective (NormedSpace.inclusionInDoubleDual ℝ Y)) (ι : Y →L[ℝ] X)
    (hι : Injective ι) (hιd : DenseRange ι) (y₀ : Y) {r T μA lB μB lf μf : ℝ} (hr : 0 < r)
    (hT : 0 < T) (hclosed : ∀ y c, IsClosed (ι '' closedBall y c))
    (S : ℝ → Y → Semigroups.StronglyContinuousSemigroup X) (M w : ℝ≥0 → ℝ)
    (hstab : ∀ (L : ℝ≥0) (v : ℝ → Y), (∀ t ∈ Icc 0 T, v t ∈ closedBall y₀ r) →
      LipschitzOnWith L (ι ∘ v) (Icc 0 T) →
      ∀ (k : ℕ) (t : Fin k → ℝ) (σ : Fin k → ℝ≥0), Antitone t → (∀ j, t j ∈ Icc 0 T) →
        ‖(List.ofFn fun j ↦ S (t j) (v (t j)) (σ j)).prod‖ ≤
          M L * Real.exp (w L * ∑ j, (σ j : ℝ)))
    (Q : Y ≃L[ℝ] X) (B : ℝ → Y → X →L[ℝ] X)
    (SB : ℝ → Y → Semigroups.StronglyContinuousSemigroup X)
    (hSB : ∀ t y, (SB t y).generator =
      (S t y).generator + (B t y : X →ₗ[ℝ] X).toPMap ⊤)
    (hQ : ∀ t y τ x, S t y τ (ι (Q.symm x)) = ι (Q.symm (SB t y τ x)))
    (hBb : ∀ t ∈ Icc 0 T, ∀ y ∈ closedBall y₀ r, ‖B t y‖ ≤ lB)
    (hBl : ∀ t ∈ Icc 0 T, ∀ y ∈ closedBall y₀ r, ∀ y' ∈ closedBall y₀ r,
      ‖B t y - B t y'‖ ≤ μB * ‖y - y'‖)
    (hBc : ∀ y ∈ closedBall y₀ r, ∀ x, ContinuousOn (fun t ↦ B t y x) (Icc 0 T))
    (AY : ℝ → Y → Y →L[ℝ] X)
    (hAY : ∀ t ∈ Icc 0 T, ∀ y ∈ closedBall y₀ r, ∀ z, ∃ h : ι z ∈ (S t y).generator.domain,
      (S t y).generator ⟨ι z, h⟩ = AY t y z)
    (hAYc : ∀ y ∈ closedBall y₀ r, ContinuousOn (fun t ↦ AY t y) (Icc 0 T))
    (hAYl : ∀ t ∈ Icc 0 T, ∀ y ∈ closedBall y₀ r, ∀ y' ∈ closedBall y₀ r,
      ‖AY t y - AY t y'‖ ≤ μA * ‖ι y - ι y'‖)
    (f : ℝ → Y → Y) (hfb : ∀ t ∈ Icc 0 T, ∀ y ∈ closedBall y₀ r, ‖f t y‖ ≤ lf)
    (hfl : ∀ t ∈ Icc 0 T, ∀ y ∈ closedBall y₀ r, ∀ y' ∈ closedBall y₀ r,
      ‖ι (f t y) - ι (f t y')‖ ≤ μf * ‖ι y - ι y'‖)
    (hfc : ∀ y ∈ closedBall y₀ r, ContinuousOn (fun t ↦ ι (f t y)) (Icc 0 T))
    (u₀ : Y) (hu₀ : u₀ ∈ ball y₀ r) :
    ∃ T' ∈ Ioc 0 T, ∃ u : ℝ → Y, u 0 = u₀ ∧ ContinuousOn u (Icc 0 T') ∧
      (∀ t ∈ Icc 0 T', u t ∈ closedBall y₀ r) ∧
      (∀ t ∈ Icc 0 T', HasDerivWithinAt (ι ∘ u) (AY t (u t) (u t) + ι (f t (u t))) (Icc 0 T') t) ∧
      ∀ u' : ℝ → Y, u' 0 = u₀ →
        (∀ t ∈ Icc 0 T', u' t ∈ closedBall y₀ r) →
        (∀ t ∈ Icc 0 T',
          HasDerivWithinAt (ι ∘ u') (AY t (u' t) (u' t) + ι (f t (u' t))) (Icc 0 T') t) →
        EqOn u' u (Icc 0 T') := by
  sorry

/-! ### Layer 3: quasilinear symmetric hyperbolic systems in `Hˢ` -/

/-- **§§3.2–3.3, local existence and uniqueness.** For a quasilinear symmetric hyperbolic system
with background `Ū`, a compact set `K` of states, an order `s > n/2 + 1` and a bound `M`, there are
a time `T` and a bound `R` such that every continuous datum with values in `K` and
`‖U₀ − Ū‖_s ≤ M` has a classical solution on `[0, T] × ℝⁿ` (§3.2) with `U − Ū ∈ C([0, T]; Hˢ)`
(§3.3) bounded by `R`, and it is the only classical solution on `[0, T) × ℝⁿ` with these data. -/
theorem localWellPosedness {n N : ℕ} (Q : QuasilinearSystem n N) {Ubar : EuclideanSpace ℝ (Fin N)}
    (hUbar : Ubar ∈ Q.domain) (hF : Q.source Ubar = 0) {K : Set (EuclideanSpace ℝ (Fin N))}
    (hK : IsCompact K) (hKG : K ⊆ Q.domain) {s : ℝ} (hs : (n : ℝ) / 2 + 1 < s) (M : ℝ) :
    ∃ T > 0, ∃ R, ∀ U₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N), Continuous U₀ →
      (∀ x, U₀ x ∈ K) → HsBound s (fun x ↦ U₀ x - Ubar) M →
      ∃ U : ℝ × EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N),
        Q.IsClassicalSolution (Icc 0 T ×ˢ univ) U ∧ (∀ x, U (0, x) = U₀ x) ∧
        HsPath s (fun t x ↦ U (t, x) - Ubar) T ∧
        (∀ t ∈ Icc 0 T, HsBound s (fun x ↦ U (t, x) - Ubar) R) ∧
        ∀ U' : ℝ × EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N),
          Q.IsClassicalSolution (Ico 0 T ×ˢ univ) U' → (∀ x, U' (0, x) = U₀ x) →
          EqOn U' U (Ico 0 T ×ˢ univ) := by
  sorry

/-- **§3.3, continuous dependence.** On a time given by `M`, `K`, `s` and the system, solutions with
data in `K`, `‖U₀ − Ū‖_s ≤ M` and converging in `Hˢ` converge in `C([0, T]; Hˢ)`. -/
theorem tendsto_of_tendsto_data {n N : ℕ} (Q : QuasilinearSystem n N)
    {Ubar : EuclideanSpace ℝ (Fin N)} (hUbar : Ubar ∈ Q.domain) (hF : Q.source Ubar = 0)
    {K : Set (EuclideanSpace ℝ (Fin N))} (hK : IsCompact K) (hKG : K ⊆ Q.domain) {s : ℝ}
    (hs : (n : ℝ) / 2 + 1 < s) (M : ℝ) :
    ∃ T > 0, ∀ (U : ℝ × EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N))
      (V : ℕ → ℝ × EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N)),
      Q.IsClassicalSolution (Icc 0 T ×ˢ univ) U →
      (∀ k, Q.IsClassicalSolution (Icc 0 T ×ˢ univ) (V k)) → (∀ x, U (0, x) ∈ K) →
      (∀ k x, V k (0, x) ∈ K) → HsBound s (fun x ↦ U (0, x) - Ubar) M →
      (∀ k, HsBound s (fun x ↦ V k (0, x) - Ubar) M) →
      (∀ ε > 0, ∀ᶠ k in atTop, HsBound s (fun x ↦ V k (0, x) - U (0, x)) ε) →
      ∀ ε > 0, ∀ᶠ k in atTop, ∀ t ∈ Icc 0 T, HsBound s (fun x ↦ V k (t, x) - U (t, x)) ε := by
  sorry

/-- **§3.3, continuation.** An `Hˢ` solution on `[0, T₁)` with values in a compact set of states
and `∫₀^{T₁} ‖∇U(t)‖_∞ dt < ∞` extends to an `Hˢ` solution on a longer interval. -/
theorem exists_extension_of_integral_lt_top {n N : ℕ} (Q : QuasilinearSystem n N)
    {Ubar : EuclideanSpace ℝ (Fin N)} (hUbar : Ubar ∈ Q.domain) (hF : Q.source Ubar = 0)
    {s T₁ : ℝ} (hs : (n : ℝ) / 2 + 1 < s) (hT₁ : 0 < T₁)
    {K₁ : Set (EuclideanSpace ℝ (Fin N))} (hK₁ : IsCompact K₁) (hK₁G : K₁ ⊆ Q.domain)
    (U : ℝ × EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N))
    (hU : Q.IsClassicalSolution (Ico 0 T₁ ×ˢ univ) U)
    (hUK : ∀ z ∈ Ico 0 T₁ ×ˢ (univ : Set (EuclideanSpace ℝ (Fin n))), U z ∈ K₁)
    (hUs : ∀ T < T₁, HsPath s (fun t x ↦ U (t, x) - Ubar) T)
    (hint : ∫⁻ t in Ico 0 T₁, ⨆ x, ‖fderiv ℝ (fun y ↦ U (t, y)) x‖ₑ < ⊤) :
    ∃ T₂ > T₁, ∃ V : ℝ × EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N),
      Q.IsClassicalSolution (Icc 0 T₂ ×ˢ univ) V ∧ EqOn V U (Ico 0 T₁ ×ˢ univ) ∧
      HsPath s (fun t x ↦ V (t, x) - Ubar) T₂ := by
  sorry

/-- **§3.4, the data-to-solution map is not uniformly continuous.** For the system
`∂ₜu + v∂ₓu = 0`, `∂ₜv = 0` on `ℝ` and every `s > 3/2` and `ρ > 0`, there is `ε > 0` such that for
every `δ > 0` two classical solutions on `[0, 1] × ℝ` have data in the ball of radius `ρ` of `Hˢ`
at distance at most `δ`, but values at `t = 1` at distance more than `ε`. -/
theorem not_uniformContinuous (Q : QuasilinearSystem 1 2) (hdom : Q.domain = univ)
    (hA0 : ∀ u, Q.timeCoefficient u = 1)
    (hA1 : ∀ u, Q.spaceCoefficient 0 u = Matrix.diagonal ![u.ofLp 1, 0])
    (hF : ∀ u, Q.source u = 0) {s ρ : ℝ} (hs : 3 / 2 < s) (hρ : 0 < ρ) :
    ∃ ε > 0, ∀ δ > 0, ∃ U V : ℝ × EuclideanSpace ℝ (Fin 1) → EuclideanSpace ℝ (Fin 2),
      Q.IsClassicalSolution (Icc 0 1 ×ˢ univ) U ∧ Q.IsClassicalSolution (Icc 0 1 ×ˢ univ) V ∧
      HsBound s (fun x ↦ U (0, x)) ρ ∧ HsBound s (fun x ↦ V (0, x)) ρ ∧
      HsBound s (fun x ↦ U (0, x) - V (0, x)) δ ∧ ¬ HsBound s (fun x ↦ U (1, x) - V (1, x)) ε := by
  sorry

/-! ### Layers 4–5: the low Mach number limit and the Euler equations -/

/-- **§4.3, the incompressible limit**, for data `(ρ̄, v₀)` with `div v₀ = 0`; `e ε` is the law at
Mach number `ε`, with pressure `ε^{−2}p`. The solutions exist on one `[0, T]` for small `ε`, and
their velocities converge uniformly on compact sets to the incompressible solution from `v₀`. -/
theorem tendsto_incompressible {n : ℕ} (hn : 2 ≤ n)
    (e : ℝ → CompressibleEuler.BarotropicEquationOfState)
    (he : ∀ ε > 0, (e ε).domain = (e 1).domain ∧ ∀ ρ, (e ε).pressure ρ = (e 1).pressure ρ / ε ^ 2)
    {ρbar s M : ℝ} (hρ : ρbar ∈ (e 1).domain) (hs : (n : ℝ) / 2 + 1 < s)
    (v₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) (hv₀ : ContDiff ℝ 1 v₀)
    (hdiv : ∀ x, LinearMap.trace ℝ (EuclideanSpace ℝ (Fin n)) (fderiv ℝ v₀ x) = 0)
    (hM : HsBound s v₀ M) :
    ∃ T > 0, ∃ ε₀ > 0, (∀ ε ∈ Ioc 0 ε₀, ∃ U : ℝ × EuclideanSpace ℝ (Fin n) →
        ℝ × EuclideanSpace ℝ (Fin n) × ℝ, (e ε).toEquationOfState.IsSolution (Icc 0 T ×ˢ univ) U ∧
        ∀ x, U (0, x) = (ρbar, v₀ x, 0)) ∧
      ∃ (u : ℝ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
        (p : ℝ → EuclideanSpace ℝ (Fin n) → ℝ),
        IsEulerHsSolution (E := EuclideanSpace ℝ (Fin n)) (s := s) (by simpa using hs) 0 T u p ∧
        (∀ x, u 0 x = v₀ x) ∧
        ∀ U : ℝ → ℝ × EuclideanSpace ℝ (Fin n) → ℝ × EuclideanSpace ℝ (Fin n) × ℝ,
          (∀ ε ∈ Ioc 0 ε₀, (e ε).toEquationOfState.IsSolution (Icc 0 T ×ˢ univ) (U ε) ∧
            ∀ x, U ε (0, x) = (ρbar, v₀ x, 0)) →
          ∀ K, IsCompact K → TendstoUniformlyOn (fun ε z ↦ (U ε z).2.1) (fun z ↦ u z.1 z.2)
            (𝓝[>] 0) (Icc 0 T ×ˢ K) := by
  sorry

/-- **§5.2, the barotropic Euler equations at real order.** Data with density in `[ρlo, ρhi]`, zero
entropy and `Hˢ` norms at most `M` about `(ρ̄, 0)` have a unique classical solution on `[0, T]`,
`T` given by `ρ̄`, `[ρlo, ρhi]`, `s` and `M`, continuous into `Hˢ`, with density `≥ ρlo/2`. -/
theorem euler_localWellPosedness {n : ℕ} (e : CompressibleEuler.BarotropicEquationOfState)
    {ρbar ρlo ρhi : ℝ} (hρ : Icc ρlo ρhi ⊆ e.domain) (hbar : ρbar ∈ Icc ρlo ρhi) {s : ℝ}
    (hs : (n : ℝ) / 2 + 1 < s) (M : ℝ) :
    ∃ T > 0, ∀ U₀ : EuclideanSpace ℝ (Fin n) → ℝ × EuclideanSpace ℝ (Fin n) × ℝ, Continuous U₀ →
      (∀ x, (U₀ x).1 ∈ Icc ρlo ρhi) → (∀ x, (U₀ x).2.2 = 0) →
      HsBound s (fun x ↦ EuclideanSpace.single (0 : Fin 1) ((U₀ x).1 - ρbar)) M →
      HsBound s (fun x ↦ (U₀ x).2.1) M →
      ∃ U : ℝ × EuclideanSpace ℝ (Fin n) → ℝ × EuclideanSpace ℝ (Fin n) × ℝ,
        e.toEquationOfState.IsSolution (Icc 0 T ×ˢ univ) U ∧ (∀ x, U (0, x) = U₀ x) ∧
        HsPath s (fun t x ↦ EuclideanSpace.single (0 : Fin 1) ((U (t, x)).1 - ρbar)) T ∧
        HsPath s (fun t x ↦ (U (t, x)).2.1) T ∧ (∀ t ∈ Icc 0 T, ∀ x, ρlo / 2 ≤ (U (t, x)).1) ∧
        ∀ U', e.toEquationOfState.IsSolution (Icc 0 T ×ˢ univ) U' → (∀ x, U' (0, x) = U₀ x) →
          EqOn U' U (Icc 0 T ×ˢ univ) := by
  sorry

/-! ### Layer 6: the Euler equations with vacuum, and blow-up -/

/-- **§6.3, Sideris' theorem.** For a convex barotropic pressure law, a background density `ρ̄`
with sound speed `σ`, and `C¹` data with zero entropy equal to `(ρ̄, 0)` outside the ball `B_R`,
with nonnegative mass excess `m₀` and `F(0) = ∫x·ρ₀v₀ > 1/I_R`, no classical solution of the Euler
equations exists on `[0, ∞) × ℝⁿ`. -/
theorem sideris_not_exists_global {n : ℕ} (hn : 1 ≤ n)
    (e : CompressibleEuler.BarotropicEquationOfState)
    (hconv : ConvexOn ℝ e.domain e.pressure) {ρbar R : ℝ} (hρbar : ρbar ∈ e.domain) (hR : 0 < R)
    (U₀ : EuclideanSpace ℝ (Fin n) → ℝ × EuclideanSpace ℝ (Fin n) × ℝ) (hU₀ : ContDiff ℝ 1 U₀)
    (hU₀e : ∀ x, (U₀ x).2.2 = 0) (hU₀R : ∀ x ∉ ball (0 : EuclideanSpace ℝ (Fin n)) R,
      U₀ x = (ρbar, 0, 0))
    (hm₀ : 0 ≤ ∫ x, ((U₀ x).1 - ρbar))
    (hF₀ : 1 / (∫ t in Ioi (0 : ℝ),
        1 / ((R + e.soundSpeed ρbar * t) ^ 2 *
          (ρbar * volume.real (ball (0 : EuclideanSpace ℝ (Fin n)) 1) *
              (R + e.soundSpeed ρbar * t) ^ n + ∫ x, ((U₀ x).1 - ρbar)))) <
      ∫ x, ⟪x, (U₀ x).1 • (U₀ x).2.1⟫_ℝ) :
    ¬ ∃ U : ℝ × EuclideanSpace ℝ (Fin n) → ℝ × EuclideanSpace ℝ (Fin n) × ℝ,
      e.toEquationOfState.IsSolution (Ici 0 ×ˢ univ) U ∧ ∀ x, U (0, x) = U₀ x := by
  sorry

end TauCetiRoadmap.QuasilinearHyperbolicSystems

/-! ### Contracts: Tau Ceti declarations used by the README -/

#check @TauCeti.CoordinateSpace
#check @TauCeti.QuasilinearSystem
#check @TauCeti.QuasilinearSystem.IsClassicalSolution
#check @TauCeti.QuasilinearSystem.symbol
#check @TauCeti.QuasilinearSystem.Dominates
#check @TauCeti.CompressibleEuler.BarotropicEquationOfState
#check @TauCeti.CompressibleEuler.BarotropicEquationOfState.polytropic
#check @TauCeti.CompressibleEuler.BarotropicEquationOfState.toEquationOfState
#check @TauCeti.CompressibleEuler.BarotropicEquationOfState.soundSpeed
#check @TauCeti.CompressibleEuler.EquationOfState
#check @TauCeti.CompressibleEuler.EquationOfState.IsSolution
#check @TemperedDistribution.exists_besselPotential_smul_eq_and_norm_sub_smul_le
#check @TemperedDistribution.exists_norm_toBesselPotentialSpace_smul_le
#check @TemperedDistribution.exists_norm_toBesselPotentialSpace_mul_le
#check @TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto
#check @BesselPotentialSpace.isCompactOperator_smulLeftContDiffMapSupportedIn
#check @BesselPotentialSpace.inclusionLp
#check @TauCeti.IsEulerHsSolution
#check @TauCeti.Semigroups.StronglyContinuousSemigroup
#check @TauCeti.Semigroups.StronglyContinuousSemigroup.generator
#check @TauCeti.Semigroups.exists_contractionSemigroup_generator_eq_iff

/-! ### Contracts: Mathlib declarations used by the README -/

#check @BesselPotentialSpace
#check @TemperedDistribution.MemSobolev
#check @TemperedDistribution.fourierMultiplierCLM
#check @Matrix.PosDef
#check @Matrix.IsHermitian
#check @norm_le_gronwallBound_of_norm_deriv_right_le
#check @ContractingWith.fixedPoint
#check @ContDiffBump
#check @MeasureTheory.convolution
#check @UnitAddTorus.mFourierCoeff
#check @IsCoercive.continuousLinearEquivOfBilin
#check @MeasureTheory.tendsto_integral_of_dominated_convergence
#check @MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg
#check @ConvexOn
#check @ContDiffAt.isSymmSndFDerivAt
#check @NormedSpace.exp
#check @LinearPMap
