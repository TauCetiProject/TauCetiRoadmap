module

public import Mathlib
public import TauCeti.Analysis.PDE.Ellipticity.Basic
public import TauCeti.Analysis.PDE.FundamentalSolution.Euclidean.Basic
public import TauCeti.Analysis.PDE.GreenFunction.Ball
public import TauCeti.Analysis.PDE.GreenFunction.HalfSpace.Basic
public import TauCeti.Analysis.PDE.Perron.Barrier
public import TauCeti.Analysis.PDE.Perron.Basic
public import TauCeti.Analysis.Sobolev.W1p.Extension

/-!
# Capacity and fine potential theory: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the roadmap, with the definitions
their statements need. Everything else the roadmap plans, including every API bullet and every
Check, lives in the README.

The conventions are the README's. The space is `EuclideanSpace ℝ (Fin n)` with Lebesgue measure,
with `2 ≤ n` (or `3 ≤ n`, or `n = 2`) as a hypothesis. Superharmonic functions take values in
`EReal`, are lower semicontinuous, are never `⊥`, satisfy the super-mean-value inequality for the
ball means `ballMean` (the supremum of the means of continuous minorants), and are not `≡ ⊤` on any
connected component. The fundamental solution `fundamentalSolution n` is `⊤` at the origin, Tau
Ceti's `newtonianKernel n` elsewhere for `n ≠ 2` and `−(2π)⁻¹ log |x|` for `n = 2`. Green functions,
potentials and capacities take values in `ℝ≥0∞`. The upper Perron–Wiener–Brelot solution
`upperPWB Ω f c` takes the datum `f` on the frontier and `c` at infinity, which matters only for
unbounded `Ω`; the lower solution is `−upperPWB Ω (−f) (−c)`. Harmonic is Mathlib's
`InnerProductSpace.HarmonicOnNhd`.

Stated here, with the README section of each: the local Riesz decomposition (§1.3); Greenian sets
for `n ≥ 3`, the symmetry of the Green function and the Green function of the unit ball for `n ≥ 3`
(§2.1); the Riesz decomposition (§2.2); Frostman's equilibrium measure, the capacity of a ball in
`ℝⁿ`, `n ≥ 3` (§3.2); capacitability of analytic sets (§3.3); polar sets as sets of outer capacity
zero (§4.1); the removability of polar sets for bounded harmonic functions and the planar Greenian
sets (§4.2); the Hausdorff
criteria (§4.3); Bôcher's theorem in the plane (§4.4); the fundamental convergence theorem (§5.1);
Wiener's resolutivity theorem on Greenian sets (§5.2); harmonic measure and the Green function
through it (§5.3); the balayage form of thinness (§6.1); the Kellogg–Evans theorem, regular points
by thinness, the regularity of points with a barrier and the agreement of the PWB solution with Tau
Ceti's Perron solution (§6.2); Wiener's criterion (§7.1);
Keldysh's uniqueness theorem (§7.2); Walsh's theorem in the form of approximation by harmonic
functions on the plane (§7.3); the polar sets as the null sets of the Sobolev capacity (§8.1);
`C_{1,2} = cap_{H¹}` and, for `n ≥ 3`, `Ṙ_{1,2} = cap*`, the `Ḣ¹` capacity in Riesz form (§8.2);
quasi-continuous representatives and their uniqueness (§9.1); Hedberg's description of `H¹₀(Ω)`
and the variational solution as the PWB solution (§9.2); the Grüter–Widman Green function with
its upper bound (§10.1); Martin's
representation theorem (§11.2); the positive harmonic functions of the half-space (§11.3); the
exterior Dirichlet problem for `n ≥ 3` and `n = 2` (§12.1); and the Phragmén–Lindelöf theorems for
bounded subharmonic functions and on the half-space (§12.2).

The README states more; the main items stated there only are: the operations on superharmonic
functions, lower envelopes, Poisson
modification and the minimum principle (§1.1); potentials of measures and their Riesz measures
(§1.2), which need the distributional Laplacian of an `EReal`-valued function; the properties of
Green functions beyond symmetry and the planar and half-space agreements (§2.1); energy (§3.1);
the maximum principle and the Dirichlet principle (§3.2); strong subadditivity (§3.3); Evans
potentials (§4.1); the extended minimum principle (§4.2); the planar Hausdorff gauge (§4.3); the
removable singularities and the punctured plane (§4.4); the properties of balayage, capacitary
potentials and swept measures, and the domination principle (§5.1); Brelot's theorem and the
absolute continuity of harmonic measures (§5.3); the fine topology (§6.1); the other forms of
regularity, bases and Kellogg's theorem (§6.2); the classical forms of Wiener's criterion (§7.1);
Wiener's approximation and Keldysh's stability theorem (§7.2), and the Keldysh–Deny theorem
(§7.3); the properties of the Sobolev, Bessel and Riesz capacities and their dual forms (Layer 8),
beyond the statements above; Lebesgue points and fine continuity (§9.1), and obstacle problems
(§9.2); Layer 10 beyond the upper bound of §10.1, among them the theorem of Littman, Stampacchia and
Weinberger and
duality solutions with measure data; the Martin compactification and minimality (§11.1) beyond the
definitions of `martinKernel`, `martinBoundary` and `IsMinimalHarmonic`; the ball (§11.3); the
planar sectors (§12.2); and the non-divergence operators of §12.3, among them the boundary weak
Harnack inequality.
-/

@[expose] public section

open MeasureTheory TauCeti TopologicalSpace Metric Filter Set
open scoped ENNReal NNReal Topology InnerProductSpace

noncomputable section

namespace TauCetiRoadmap.CapacityAndFinePotentialTheory

variable {n : ℕ}

/-! ### Layer 1: superharmonic functions -/

/-- The mean of `s` over the ball `B(x, r)`: the supremum of the means over `B(x, r)` of the
continuous real functions that are `≤ s` on the closed ball (README, Conventions). -/
def ballMean (s : EuclideanSpace ℝ (Fin n) → EReal) (x : EuclideanSpace ℝ (Fin n)) (r : ℝ) :
    EReal :=
  ⨆ (φ : C(EuclideanSpace ℝ (Fin n), ℝ)) (_ : ∀ y ∈ closedBall x r, (φ y : EReal) ≤ s y),
    ((⨍ y in ball x r, φ y : ℝ) : EReal)

/-- `s` is superharmonic on `Ω` (README, Conventions): lower semicontinuous, never `⊥`, at least
its ball means on closed balls in `Ω`, and not `≡ ⊤` on any connected component of `Ω`. -/
def IsSuperharmonicOn (s : EuclideanSpace ℝ (Fin n) → EReal)
    (Ω : Set (EuclideanSpace ℝ (Fin n))) : Prop :=
  LowerSemicontinuousOn s Ω ∧ (∀ x ∈ Ω, s x ≠ ⊥) ∧
    (∀ x ∈ Ω, ∀ r > 0, closedBall x r ⊆ Ω → ballMean s x r ≤ s x) ∧
    ∀ x ∈ Ω, ∃ y ∈ connectedComponentIn Ω x, s y ≠ ⊤

/-- `s` is subharmonic on `Ω` when `−s` is superharmonic there: PDE §3.2a's subharmonic
functions that are not `≡ ⊥` on any component. -/
def IsSubharmonicOn (s : EuclideanSpace ℝ (Fin n) → EReal)
    (Ω : Set (EuclideanSpace ℝ (Fin n))) : Prop :=
  IsSuperharmonicOn (fun x => -s x) Ω

/-- The fundamental solution of `−Δ`: `⊤` at the origin, `newtonianKernel n` elsewhere for
`n ≠ 2`, and `−(2π)⁻¹ log |x|` for `n = 2`. -/
def fundamentalSolution (n : ℕ) (x : EuclideanSpace ℝ (Fin n)) : EReal :=
  if x = 0 then ⊤
  else if n = 2 then ((-(2 * Real.pi)⁻¹ * Real.log ‖x‖ : ℝ) : EReal)
  else (newtonianKernel n x : EReal)

/-- The Newtonian potential `U^μ(x) = ∫ Φ(x − y) dμ(y)`, as the difference of the integrals of the
positive and negative parts of `Φ`. -/
def newtonianPotential (n : ℕ) (μ : Measure (EuclideanSpace ℝ (Fin n)))
    (x : EuclideanSpace ℝ (Fin n)) : EReal :=
  ((∫⁻ y, (fundamentalSolution n (x - y)).toENNReal ∂μ : ℝ≥0∞) : EReal) -
    ((∫⁻ y, (-fundamentalSolution n (x - y)).toENNReal ∂μ : ℝ≥0∞) : EReal)

/-- **The local Riesz decomposition** (§1.3): on every open `V` with compact closure in `Ω`, a
superharmonic `s` is the potential of a finite measure carried by `V` plus a harmonic function.
By the uniqueness of Riesz measures (§1.2), that measure is the restriction to `V` of `−Δs`. -/
theorem exists_riesz_decomposition_local (hn : 2 ≤ n) {Ω V : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) {s : EuclideanSpace ℝ (Fin n) → EReal} (hs : IsSuperharmonicOn s Ω)
    (hV : IsOpen V) (hVc : IsCompact (closure V)) (hVΩ : closure V ⊆ Ω) :
    ∃ (μ : Measure (EuclideanSpace ℝ (Fin n))) (h : EuclideanSpace ℝ (Fin n) → ℝ),
      IsFiniteMeasure μ ∧ μ Vᶜ = 0 ∧ InnerProductSpace.HarmonicOnNhd h V ∧
        ∀ x ∈ V, s x = newtonianPotential n μ x + (h x : EReal) := by
  sorry

/-! ### Layer 2: Green functions -/

/-- `Ω` is Greenian when it is open and, for each `x ∈ Ω`, `Φ(· − x)` has a harmonic minorant on
`Ω` (§2.1). -/
def IsGreenian (Ω : Set (EuclideanSpace ℝ (Fin n))) : Prop :=
  IsOpen Ω ∧ ∀ x ∈ Ω, ∃ h : EuclideanSpace ℝ (Fin n) → ℝ,
    InnerProductSpace.HarmonicOnNhd h Ω ∧ ∀ y ∈ Ω, (h y : EReal) ≤ fundamentalSolution n (y - x)

/-- The greatest harmonic minorant of `s` on `Ω`, as the supremum of its harmonic minorants. -/
def greatestHarmonicMinorant (s : EuclideanSpace ℝ (Fin n) → EReal)
    (Ω : Set (EuclideanSpace ℝ (Fin n))) (y : EuclideanSpace ℝ (Fin n)) : EReal :=
  ⨆ (h : EuclideanSpace ℝ (Fin n) → ℝ)
    (_ : InnerProductSpace.HarmonicOnNhd h Ω ∧ ∀ z ∈ Ω, (h z : EReal) ≤ s z), (h y : EReal)

/-- The Green function `G_Ω(x, y) = Φ(x − y) − h_x(y)`, with `h_x` the greatest harmonic minorant
of `Φ(· − x)` on `Ω` (§2.1). -/
def greenFunction (Ω : Set (EuclideanSpace ℝ (Fin n))) (x y : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  (fundamentalSolution n (x - y) -
    greatestHarmonicMinorant (fun z => fundamentalSolution n (z - x)) Ω y).toENNReal

/-- Every open set is Greenian when `n ≥ 3` (§2.1). -/
theorem isGreenian_of_three_le (hn : 3 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) : IsGreenian Ω := by
  sorry

/-- The Green function is symmetric (§2.1). -/
theorem greenFunction_symm {Ω : Set (EuclideanSpace ℝ (Fin n))} (hΩ : IsGreenian Ω)
    {x y : EuclideanSpace ℝ (Fin n)} (hx : x ∈ Ω) (hy : y ∈ Ω) :
    greenFunction Ω x y = greenFunction Ω y x := by
  sorry

/-- The Green function of the unit ball is Tau Ceti's `ballGreenKernel n` for `n ≥ 3` (§2.1). -/
theorem greenFunction_unitBall (hn : 3 ≤ n) {x y : EuclideanSpace ℝ (Fin n)}
    (hx : x ∈ ball (0 : EuclideanSpace ℝ (Fin n)) 1)
    (hy : y ∈ ball (0 : EuclideanSpace ℝ (Fin n)) 1)
    (hxy : x ≠ y) :
    greenFunction (ball (0 : EuclideanSpace ℝ (Fin n)) 1) x y =
      ENNReal.ofReal (ballGreenKernel n x y) := by
  sorry

/-- The Green potential `G_Ω μ(x) = ∫ G_Ω(x, y) dμ(y)` (§2.2). -/
def greenPotential (Ω : Set (EuclideanSpace ℝ (Fin n))) (μ : Measure (EuclideanSpace ℝ (Fin n)))
    (x : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  ∫⁻ y, greenFunction Ω x y ∂μ

/-- **The Riesz decomposition** (§2.2): a superharmonic function with a harmonic minorant on a
Greenian set is the Green potential of a measure, its Riesz measure, plus its greatest harmonic
minorant. -/
theorem riesz_decomposition (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsGreenian Ω) {s : EuclideanSpace ℝ (Fin n) → EReal} (hs : IsSuperharmonicOn s Ω)
    (hmin : ∃ h₀ : EuclideanSpace ℝ (Fin n) → ℝ, InnerProductSpace.HarmonicOnNhd h₀ Ω ∧
      ∀ x ∈ Ω, (h₀ x : EReal) ≤ s x) :
    ∃ (μ : Measure (EuclideanSpace ℝ (Fin n))) (h : EuclideanSpace ℝ (Fin n) → ℝ),
      μ Ωᶜ = 0 ∧ InnerProductSpace.HarmonicOnNhd h Ω ∧
        (∀ x ∈ Ω, (h x : EReal) = greatestHarmonicMinorant s Ω x) ∧
        ∀ x ∈ Ω, s x = (greenPotential Ω μ x : EReal) + (h x : EReal) := by
  sorry

/-! ### Layer 3: capacity -/

/-- The energy `I(μ) = ∫∫ G_Ω(x, y) dμ(x) dμ(y)` (§3.1). -/
def greenEnergy (Ω : Set (EuclideanSpace ℝ (Fin n))) (μ : Measure (EuclideanSpace ℝ (Fin n))) :
    ℝ≥0∞ :=
  ∫⁻ x, greenPotential Ω μ x ∂μ

/-- The Green capacity of `K` relative to `Ω`: the supremum of `μ(K)` over the measures carried by
`K` whose Green potential is at most `1` on `Ω` (§3.2). -/
def greenCapacity (Ω K : Set (EuclideanSpace ℝ (Fin n))) : ℝ≥0∞ :=
  ⨆ (μ : Measure (EuclideanSpace ℝ (Fin n)))
    (_ : μ Kᶜ = 0 ∧ ∀ x ∈ Ω, greenPotential Ω μ x ≤ 1), μ K

/-- The outer capacity: the infimum over open `U ⊇ A` of the inner capacity of `U` (§3.3). -/
def outerGreenCapacity (Ω A : Set (EuclideanSpace ℝ (Fin n))) : ℝ≥0∞ :=
  ⨅ (U : Set (EuclideanSpace ℝ (Fin n))) (_ : IsOpen U ∧ A ⊆ U),
    ⨆ (K : Set (EuclideanSpace ℝ (Fin n))) (_ : IsCompact K ∧ K ⊆ U), greenCapacity Ω K

/-- **Frostman's theorem** (§3.2): a compact set of positive capacity carries a unique equilibrium
measure, whose potential is at most `1` on `Ω` and equal to `1` on `K` outside a set whose compact
subsets have capacity zero, and whose mass and energy are the capacity. -/
theorem exists_equilibriumMeasure (hn : 2 ≤ n) {Ω K : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsGreenian Ω) (hK : IsCompact K) (hKΩ : K ⊆ Ω) (hcap : 0 < greenCapacity Ω K) :
    ∃! μ : Measure (EuclideanSpace ℝ (Fin n)), μ Kᶜ = 0 ∧
      (∀ x ∈ Ω, greenPotential Ω μ x ≤ 1) ∧
      (∀ K' ⊆ {x ∈ K | greenPotential Ω μ x < 1}, IsCompact K' → greenCapacity Ω K' = 0) ∧
      μ K = greenCapacity Ω K ∧ greenEnergy Ω μ = greenCapacity Ω K := by
  sorry

/-- The Newtonian capacity of `B̄(0, r)` in `ℝⁿ`, `n ≥ 3`, is `(n − 2)σ_{n−1}r^{n−2}`, with
`σ_{n−1} = n|B₁|` (§3.2). -/
theorem greenCapacity_closedBall (hn : 3 ≤ n) {r : ℝ} (hr : 0 < r) :
    greenCapacity Set.univ (closedBall (0 : EuclideanSpace ℝ (Fin n)) r) =
      ENNReal.ofReal (((n : ℝ) - 2) * ((n : ℝ) *
        volume.real (ball (0 : EuclideanSpace ℝ (Fin n)) 1)) * r ^ ((n : ℝ) - 2)) := by
  sorry

/-- **Capacitability** (§3.3, Choquet): analytic subsets of a Greenian set have outer capacity equal
to inner capacity. -/
theorem outerGreenCapacity_eq_iSup_isCompact (hn : 2 ≤ n) {Ω A : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsGreenian Ω) (hAΩ : A ⊆ Ω) (hA : AnalyticSet A) :
    outerGreenCapacity Ω A =
      ⨆ (K : Set (EuclideanSpace ℝ (Fin n))) (_ : IsCompact K ∧ K ⊆ A), greenCapacity Ω K := by
  sorry

/-! ### Layer 4: polar sets -/

/-- `Z` is polar when each of its points has an open neighbourhood `W` carrying a superharmonic
function equal to `⊤` on `Z ∩ W` (§4.1). -/
def IsPolar (Z : Set (EuclideanSpace ℝ (Fin n))) : Prop :=
  ∀ x ∈ Z, ∃ W : Set (EuclideanSpace ℝ (Fin n)), IsOpen W ∧ x ∈ W ∧
    ∃ s : EuclideanSpace ℝ (Fin n) → EReal, IsSuperharmonicOn s W ∧ ∀ y ∈ Z ∩ W, s y = ⊤

/-- Polar subsets of a Greenian set are its sets of outer capacity zero (§4.1). -/
theorem isPolar_iff_outerGreenCapacity_eq_zero (hn : 2 ≤ n) {Ω Z : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsGreenian Ω) (hZ : Z ⊆ Ω) : IsPolar Z ↔ outerGreenCapacity Ω Z = 0 := by
  sorry

/-- **Removability** (§4.2): a function harmonic off a relatively closed polar set and bounded near
each of its points extends harmonically. -/
theorem exists_harmonic_extension_of_isPolar (hn : 2 ≤ n) {Ω Z F : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) (hF : IsClosed F) (hZF : Z = F ∩ Ω) (hZ : IsPolar Z)
    {u : EuclideanSpace ℝ (Fin n) → ℝ} (hu : InnerProductSpace.HarmonicOnNhd u (Ω \ Z))
    (hbdd : ∀ z ∈ Z, ∃ W ∈ 𝓝 z, ∃ C : ℝ, ∀ y ∈ W \ Z, |u y| ≤ C) :
    ∃ v : EuclideanSpace ℝ (Fin n) → ℝ, InnerProductSpace.HarmonicOnNhd v Ω ∧ EqOn v u (Ω \ Z) := by
  sorry

/-- **Planar Greenian sets** (§4.2): a planar open set is Greenian exactly when its complement is
not polar. -/
theorem isGreenian_iff_not_isPolar_compl {Ω : Set (EuclideanSpace ℝ (Fin 2))} (hΩ : IsOpen Ω) :
    IsGreenian Ω ↔ ¬ IsPolar Ωᶜ := by
  sorry

/-- Sets of finite `(n − 2)`-dimensional Hausdorff measure are polar, `n ≥ 3` (§4.3). -/
theorem isPolar_of_hausdorffMeasure_ne_top (hn : 3 ≤ n) {Z : Set (EuclideanSpace ℝ (Fin n))}
    (hZ : μH[(n : ℝ) - 2] Z ≠ ⊤) : IsPolar Z := by
  sorry

/-- A compact set of Hausdorff dimension greater than `n − 2` is not polar (§4.3). -/
theorem not_isPolar_of_lt_dimH (hn : 2 ≤ n) {K : Set (EuclideanSpace ℝ (Fin n))}
    (hK : IsCompact K) (hdim : ENNReal.ofReal ((n : ℝ) - 2) < dimH K) : ¬ IsPolar K := by
  sorry

/-- **Bôcher's theorem in the plane** (§4.4). -/
theorem exists_eq_harmonic_add_mul_log_of_pos {a : EuclideanSpace ℝ (Fin 2)} {r : ℝ}
    {u : EuclideanSpace ℝ (Fin 2) → ℝ}
    (hu : InnerProductSpace.HarmonicOnNhd u (ball a r \ {a}))
    (hpos : ∀ x ∈ ball a r \ {a}, 0 < u x) :
    ∃ (v : EuclideanSpace ℝ (Fin 2) → ℝ) (b : ℝ), 0 ≤ b ∧
      InnerProductSpace.HarmonicOnNhd v (ball a r) ∧
      ∀ x ∈ ball a r \ {a}, u x = v x + b * (-(2 * Real.pi)⁻¹ * Real.log ‖x - a‖) := by
  sorry

/-! ### Layer 5: balayage and harmonic measure -/

/-- The lower semicontinuous regularization `û(x) = min(u(x), liminf_{y→x} u(y))`. -/
def lscRegularization (u : EuclideanSpace ℝ (Fin n) → EReal) (x : EuclideanSpace ℝ (Fin n)) :
    EReal :=
  min (u x) (liminf u (𝓝[≠] x))

/-- **The fundamental convergence theorem** (§5.1): the infimum of a family of
superharmonic functions, locally uniformly bounded below, differs from its regularization only on
a polar set. -/
theorem isPolar_setOf_lscRegularization_lt (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) {F : Set (EuclideanSpace ℝ (Fin n) → EReal)}
    (hF : ∀ f ∈ F, IsSuperharmonicOn f Ω)
    (hbdd : ∀ x ∈ Ω, ∃ W ∈ 𝓝 x, ∃ c : ℝ, ∀ f ∈ F, ∀ y ∈ W, (c : EReal) ≤ f y) :
    IsPolar {x ∈ Ω | lscRegularization (fun y => ⨅ f ∈ F, f y) x < ⨅ f ∈ F, f x} := by
  sorry

/-- The reduced function `R^A_s`: the infimum of the nonnegative superharmonic functions on `Ω`
that are `≥ s` on `A` (§5.1). -/
def reducedFunction (Ω A : Set (EuclideanSpace ℝ (Fin n))) (s : EuclideanSpace ℝ (Fin n) → EReal)
    (x : EuclideanSpace ℝ (Fin n)) : EReal :=
  ⨅ (v : EuclideanSpace ℝ (Fin n) → EReal)
    (_ : IsSuperharmonicOn v Ω ∧ (∀ y ∈ Ω, 0 ≤ v y) ∧ ∀ y ∈ A, s y ≤ v y), v x

/-- The balayage `R̂^A_s`, the regularization of the reduced function (§5.1). -/
def balayage (Ω A : Set (EuclideanSpace ℝ (Fin n))) (s : EuclideanSpace ℝ (Fin n) → EReal) :
    EuclideanSpace ℝ (Fin n) → EReal :=
  lscRegularization (reducedFunction Ω A s)

/-- The upper class of the Perron–Wiener–Brelot method (§5.2): on each component of `Ω` either
superharmonic or `≡ ⊤`, bounded below, with `liminf ≥ f` at the frontier and `≥ c` at infinity
when `Ω` is unbounded. -/
def IsUpperPWBClass (Ω : Set (EuclideanSpace ℝ (Fin n))) (f : EuclideanSpace ℝ (Fin n) → EReal)
    (c : EReal) (u : EuclideanSpace ℝ (Fin n) → EReal) : Prop :=
  (∀ x ∈ Ω, IsSuperharmonicOn u (connectedComponentIn Ω x) ∨
      ∀ y ∈ connectedComponentIn Ω x, u y = ⊤) ∧
    (∃ m : ℝ, ∀ x ∈ Ω, (m : EReal) ≤ u x) ∧ (∀ ξ ∈ frontier Ω, f ξ ≤ liminf u (𝓝[Ω] ξ)) ∧
    (¬ Bornology.IsBounded Ω → c ≤ liminf u (cocompact (EuclideanSpace ℝ (Fin n)) ⊓ 𝓟 Ω))

/-- The upper PWB solution `H̄_f`, the infimum of the upper class (§5.2). -/
def upperPWB (Ω : Set (EuclideanSpace ℝ (Fin n))) (f : EuclideanSpace ℝ (Fin n) → EReal)
    (c : EReal) (x : EuclideanSpace ℝ (Fin n)) : EReal :=
  ⨅ (u : EuclideanSpace ℝ (Fin n) → EReal) (_ : IsUpperPWBClass Ω f c u), u x

/-- **Wiener's resolutivity theorem** (§5.2): on a Greenian set, continuous data on the frontier,
with limit `c` at infinity, are resolutive. -/
theorem isResolutive_of_continuousOn (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsGreenian Ω) {f : EuclideanSpace ℝ (Fin n) → ℝ} {c : ℝ}
    (hf : ContinuousOn f (frontier Ω))
    (hfc : Tendsto f (cocompact (EuclideanSpace ℝ (Fin n)) ⊓ 𝓟 (frontier Ω)) (𝓝 c)) :
    ∃ h : EuclideanSpace ℝ (Fin n) → ℝ, InnerProductSpace.HarmonicOnNhd h Ω ∧
      ∀ x ∈ Ω, upperPWB Ω (fun y => (f y : EReal)) c x = h x ∧
        -upperPWB Ω (fun y => ((-f y : ℝ) : EReal)) ((-c : ℝ) : EReal) x = h x := by
  sorry

/-- **Harmonic measure** (§5.3): for bounded `Ω` and `x ∈ Ω` there is a unique probability measure
on the frontier integrating every continuous datum to its PWB solution at `x`. -/
theorem exists_harmonicMeasure (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))} (hΩ : IsOpen Ω)
    (hb : Bornology.IsBounded Ω) {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ Ω) :
    ∃! ω : Measure (EuclideanSpace ℝ (Fin n)), IsProbabilityMeasure ω ∧ ω (frontier Ω)ᶜ = 0 ∧
      ∀ f : C(EuclideanSpace ℝ (Fin n), ℝ),
        upperPWB Ω (fun y => (f y : EReal)) 0 x = ((∫ y, f y ∂ω : ℝ) : EReal) := by
  sorry

/-- The Green function of a bounded open set through harmonic measure (§5.3). -/
theorem greenFunction_eq_sub_integral_harmonicMeasure (hn : 2 ≤ n)
    {Ω : Set (EuclideanSpace ℝ (Fin n))} (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    {x y : EuclideanSpace ℝ (Fin n)} (hx : x ∈ Ω) (hy : y ∈ Ω)
    {ω : Measure (EuclideanSpace ℝ (Fin n))} (hω : IsProbabilityMeasure ω)
    (hωΩ : ω (frontier Ω)ᶜ = 0)
    (hωf : ∀ f : C(EuclideanSpace ℝ (Fin n), ℝ),
      upperPWB Ω (fun y => (f y : EReal)) 0 x = ((∫ y, f y ∂ω : ℝ) : EReal)) :
    (greenFunction Ω x y : EReal) =
      fundamentalSolution n (x - y) -
        ((∫ z, (fundamentalSolution n (z - y)).toReal ∂ω : ℝ) : EReal) := by
  sorry

/-! ### Layer 6: thinness and the fine topology -/

/-- `A` is thin at `x` when `x` is not in the closure of `A ∖ {x}`, or some superharmonic function
near `x` has `liminf` along `A ∖ {x}` greater than its value at `x` (§6.1). -/
def IsThinAt (A : Set (EuclideanSpace ℝ (Fin n))) (x : EuclideanSpace ℝ (Fin n)) : Prop :=
  x ∉ closure (A \ {x}) ∨ ∃ W : Set (EuclideanSpace ℝ (Fin n)), IsOpen W ∧ x ∈ W ∧
    ∃ s : EuclideanSpace ℝ (Fin n) → EReal, IsSuperharmonicOn s W ∧
      s x < liminf s (𝓝[A \ {x}] x)

/-- **The balayage form of thinness** (§6.1). -/
theorem isThinAt_iff_balayage_lt_one (hn : 2 ≤ n) {Ω A : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsGreenian Ω) (hA : A ⊆ Ω) {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ Ω) :
    IsThinAt A x ↔ ∃ r > 0, balayage Ω (A ∩ ball x r) (fun _ => 1) x < 1 := by
  sorry

/-- **The Kellogg–Evans theorem** (§6.2): the points of `A` at which `A` is thin form a polar
set. -/
theorem isPolar_setOf_mem_isThinAt (hn : 2 ≤ n) (A : Set (EuclideanSpace ℝ (Fin n))) :
    IsPolar {x ∈ A | IsThinAt A x} := by
  sorry

/-- **Regular points** (§6.2): at a frontier point `ξ` of a bounded open set, the PWB solutions of
all continuous data tend to their values at `ξ` exactly when the complement is not thin at `ξ`. -/
theorem tendsto_upperPWB_iff_not_isThinAt (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω) {ξ : EuclideanSpace ℝ (Fin n)}
    (hξ : ξ ∈ frontier Ω) :
    (∀ f : C(EuclideanSpace ℝ (Fin n), ℝ), Tendsto (upperPWB Ω (fun y => (f y : EReal)) 0)
        (𝓝[Ω] ξ) (𝓝 ((f ξ : ℝ) : EReal))) ↔ ¬ IsThinAt Ωᶜ ξ := by
  sorry

/-- **Barriers** (§6.2): the complement of a bounded open set is not thin at a point with a
barrier, which is therefore regular. -/
theorem not_isThinAt_of_isBarrier (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω) {ξ : EuclideanSpace ℝ (Fin n)}
    {w : EuclideanSpace ℝ (Fin n) → ℝ} (hw : IsBarrier Ω ξ w) : ¬ IsThinAt Ωᶜ ξ := by
  sorry

/-- The PWB solution of continuous data on a bounded open set is Tau Ceti's Perron solution when
the frontier points without a barrier form a polar set (§6.2). -/
theorem upperPWB_eq_perronSolution (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hbar : IsPolar {ξ ∈ frontier Ω | ∀ w : EuclideanSpace ℝ (Fin n) → ℝ, ¬ IsBarrier Ω ξ w})
    {f : EuclideanSpace ℝ (Fin n) → ℝ} (hf : ContinuousOn f (frontier Ω))
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ Ω) :
    upperPWB Ω (fun y => (f y : EReal)) 0 x = (perronSolution Ω f x : EReal) := by
  sorry

/-! ### Layer 7: Wiener's criterion, Keldysh's theorems and harmonic approximation -/

/-- **Wiener's criterion** (§7.1): `A` is thin at `ξ` exactly when the series of the capacities of
its dyadic shells about `ξ`, relative to `B(ξ, 1)` and divided by those of the balls, converges. -/
theorem isThinAt_iff_tsum_ne_top (hn : 2 ≤ n) (A : Set (EuclideanSpace ℝ (Fin n)))
    (ξ : EuclideanSpace ℝ (Fin n)) :
    IsThinAt A ξ ↔
      ∑' k : ℕ, outerGreenCapacity (ball ξ 1)
          (A ∩ {x | (1 / 2 : ℝ) ^ (k + 2) ≤ dist x ξ ∧ dist x ξ ≤ (1 / 2 : ℝ) ^ (k + 1)}) /
        greenCapacity (ball ξ 1) (closedBall ξ ((1 / 2 : ℝ) ^ (k + 1))) ≠ ⊤ := by
  sorry

open Classical in
/-- The extension by `0` of a function on the frontier, as a PWB datum. -/
def frontierExtend (Ω : Set (EuclideanSpace ℝ (Fin n))) (f : C(frontier Ω, ℝ))
    (y : EuclideanSpace ℝ (Fin n)) : EReal :=
  if hy : y ∈ frontier Ω then (f ⟨y, hy⟩ : EReal) else 0

/-- **Keldysh's uniqueness theorem** (§7.2): a positive linear map from continuous boundary data to
harmonic functions that agrees with classical solutions is the PWB solution. -/
theorem linearMap_eq_upperPWB (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))} (hΩ : IsOpen Ω)
    (hb : Bornology.IsBounded Ω) (T : C(frontier Ω, ℝ) →ₗ[ℝ] (EuclideanSpace ℝ (Fin n) → ℝ))
    (hpos : ∀ f, 0 ≤ f → ∀ x ∈ Ω, 0 ≤ T f x)
    (harm : ∀ f, InnerProductSpace.HarmonicOnNhd (T f) Ω)
    (hclass : ∀ (f : C(frontier Ω, ℝ)) (h : EuclideanSpace ℝ (Fin n) → ℝ),
      InnerProductSpace.HarmonicOnNhd h Ω → ContinuousOn h (closure Ω) →
        (∀ ξ : frontier Ω, h ξ = f ξ) → ∀ x ∈ Ω, T f x = h x)
    (f : C(frontier Ω, ℝ)) {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ Ω) :
    (T f x : EReal) = upperPWB Ω (frontierExtend Ω f) 0 x := by
  sorry

/-- **Walsh's theorem** (§7.3), with harmonic functions on the plane in place of the harmonic
polynomials that are their Taylor polynomials. -/
theorem exists_harmonicOnNhd_univ_abs_sub_lt {K : Set (EuclideanSpace ℝ (Fin 2))}
    (hK : IsCompact K) (hKc : IsConnected Kᶜ)
    {f : EuclideanSpace ℝ (Fin 2) → ℝ} (hf : ContinuousOn f K)
    (hfh : InnerProductSpace.HarmonicOnNhd f (interior K)) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : EuclideanSpace ℝ (Fin 2) → ℝ, InnerProductSpace.HarmonicOnNhd H Set.univ ∧
      ∀ x ∈ K, |H x - f x| < ε := by
  sorry

/-! ### Layer 8: capacities of function spaces -/

/-- The Sobolev space `H¹(ℝⁿ)`. -/
abbrev H1 (n : ℕ) := W1p (volume : Measure (EuclideanSpace ℝ (Fin n))) ⊤ 2

/-- The Sobolev capacity `cap_{H¹}(A)`: the infimum of `∫ (u² + |∇u|²)` over `u ∈ H¹(ℝⁿ)` with
`u ≥ 1` almost everywhere on a neighbourhood of `A` (§8.1). -/
def sobolevCapacity (A : Set (EuclideanSpace ℝ (Fin n))) : ℝ≥0∞ :=
  ⨅ (u : H1 n) (_ : ∃ U : Set (EuclideanSpace ℝ (Fin n)), IsOpen U ∧ A ⊆ U ∧
      ∀ᵐ x ∂(volume.restrict U), 1 ≤ W1p.value u x),
    ENNReal.ofReal (‖W1p.value u‖ ^ 2 + ‖W1p.gradient u‖ ^ 2)

/-- The polar sets are the sets of Sobolev capacity zero (§8.1). -/
theorem sobolevCapacity_eq_zero_iff_isPolar (hn : 2 ≤ n) (A : Set (EuclideanSpace ℝ (Fin n))) :
    sobolevCapacity A = 0 ↔ IsPolar A := by
  sorry

/-- The Bessel kernel `G_α`, `α > 0`, whose Fourier transform is `(1 + 4π²|ξ|²)^{−α/2}` (§8.2). -/
def besselKernel (n : ℕ) (α : ℝ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  ((4 * Real.pi) ^ (α / 2) * Real.Gamma (α / 2))⁻¹ *
    ∫ δ in Ioi (0 : ℝ), Real.exp (-Real.pi * ‖x‖ ^ 2 / δ) * Real.exp (-δ / (4 * Real.pi)) *
      δ ^ ((α - n) / 2 - 1)

/-- The Riesz kernel `I_α(x) = c_{n,α}|x|^{α−n}`, `0 < α < n`, whose Fourier transform is
`(2π|ξ|)^{−α}` (§8.2). -/
def rieszKernel (n : ℕ) (α : ℝ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  Real.Gamma ((n - α) / 2) / (2 ^ α * Real.pi ^ ((n : ℝ) / 2) * Real.Gamma (α / 2)) *
    ‖x‖ ^ (α - n)

/-- The capacity of `A` for a positive kernel `k`: the infimum of `‖f‖²_{L²}` over `f ≥ 0` with
`k ∗ f ≥ 1` on `A`. -/
def kernelCapacity (k : EuclideanSpace ℝ (Fin n) → ℝ) (A : Set (EuclideanSpace ℝ (Fin n))) :
    ℝ≥0∞ :=
  ⨅ (f : EuclideanSpace ℝ (Fin n) → ℝ≥0∞)
    (_ : Measurable f ∧ ∀ x ∈ A, 1 ≤ ∫⁻ y, ENNReal.ofReal (k (x - y)) * f y),
    ∫⁻ y, f y ^ 2

/-- The Bessel capacity `C_{α,2}` (§8.2). -/
def besselCapacity (n : ℕ) (α : ℝ) (A : Set (EuclideanSpace ℝ (Fin n))) : ℝ≥0∞ :=
  kernelCapacity (besselKernel n α) A

/-- The Riesz capacity `Ṙ_{α,2}`, `2α < n` (§8.2). -/
def rieszCapacity (n : ℕ) (α : ℝ) (A : Set (EuclideanSpace ℝ (Fin n))) : ℝ≥0∞ :=
  kernelCapacity (rieszKernel n α) A

/-- The Bessel capacity `C_{1,2}` is the Sobolev capacity `cap_{H¹}` (§8.2). -/
theorem besselCapacity_one_eq_sobolevCapacity (hn : 2 ≤ n) (A : Set (EuclideanSpace ℝ (Fin n))) :
    besselCapacity n 1 A = sobolevCapacity A := by
  sorry

/-- For `n ≥ 3` the Riesz capacity `Ṙ_{1,2}`, the `Ḣ¹` capacity in Riesz form, is the outer
Newtonian capacity `cap*` (§8.2). -/
theorem rieszCapacity_one_eq_outerGreenCapacity (hn : 3 ≤ n) (A : Set (EuclideanSpace ℝ (Fin n))) :
    rieszCapacity n 1 A = outerGreenCapacity Set.univ A := by
  sorry

/-! ### Layer 9: quasi-continuity and the space `H¹₀` -/

/-- `u` is quasi-continuous when it is continuous outside open sets of arbitrarily small Sobolev
capacity (§9.1). -/
def QuasiContinuous (u : EuclideanSpace ℝ (Fin n) → ℝ) : Prop :=
  ∀ ε > (0 : ℝ≥0∞), ∃ G : Set (EuclideanSpace ℝ (Fin n)), IsOpen G ∧ sobolevCapacity G < ε ∧
    ContinuousOn u Gᶜ

/-- **Quasi-continuous representatives** (§9.1): every `u ∈ H¹(ℝⁿ)` has one. -/
theorem exists_quasiContinuous_ae_eq (hn : 2 ≤ n) (u : H1 n) :
    ∃ w : EuclideanSpace ℝ (Fin n) → ℝ, QuasiContinuous w ∧ w =ᵐ[volume] ⇑(W1p.value u) := by
  sorry

/-- **Uniqueness** (§9.1, Kilpeläinen): quasi-continuous functions that agree almost everywhere
agree outside a set of Sobolev capacity zero. -/
theorem sobolevCapacity_setOf_ne_eq_zero (hn : 2 ≤ n) {v w : EuclideanSpace ℝ (Fin n) → ℝ}
    (hv : QuasiContinuous v) (hw : QuasiContinuous w) (h : v =ᵐ[volume] w) :
    sobolevCapacity {x | v x ≠ w x} = 0 := by
  sorry

/-- **Hedberg's theorem** (§9.2): `u ∈ H¹(ℝⁿ)` is the extension by `0` of an element of `H¹₀(Ω)`
exactly when a quasi-continuous representative vanishes quasi-everywhere outside `Ω`. -/
theorem mem_H10_iff_quasiContinuous_eq_zero (hn : 2 ≤ n)
    (Ω : Opens (EuclideanSpace ℝ (Fin n))) (u : H1 n) :
    (∃ v : W1p0 (volume : Measure (EuclideanSpace ℝ (Fin n))) Ω 2,
        ((W1p0.extendByZeroL le_top v : W1p0 volume ⊤ 2) : H1 n) = u) ↔
      ∃ w : EuclideanSpace ℝ (Fin n) → ℝ, QuasiContinuous w ∧
        w =ᵐ[volume] ⇑(W1p.value u) ∧
        sobolevCapacity {x | x ∉ Ω ∧ w x ≠ 0} = 0 := by
  sorry

/-- **The variational solution is the PWB solution** (§9.2): on a bounded open set, the weakly
harmonic `u ∈ F + H¹₀(Ω)` with `F ∈ C_c^∞(ℝⁿ)` is `H_F` almost everywhere. -/
theorem eq_upperPWB_of_sub_mem_H10 (hn : 2 ≤ n) {Ω : Opens (EuclideanSpace ℝ (Fin n))}
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin n))))
    {F : EuclideanSpace ℝ (Fin n) → ℝ} (hF : ContDiff ℝ (⊤ : ℕ∞) F) (hFc : HasCompactSupport F)
    (v : W1p0 (volume : Measure (EuclideanSpace ℝ (Fin n))) Ω 2)
    (hweak : ∀ φ : EuclideanSpace ℝ (Fin n) → ℝ, ContDiff ℝ (⊤ : ℕ∞) φ → HasCompactSupport φ →
      tsupport φ ⊆ Ω →
        ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin n))),
          ⟪gradient F x + W1p.gradient (v : W1p volume Ω 2) x, gradient φ x⟫_ℝ = 0) :
    ∀ᵐ x ∂(volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin n)))),
      ((F x + W1p.value (v : W1p volume Ω 2) x : ℝ) : EReal) =
        upperPWB Ω (fun y => (F y : EReal)) 0 x := by
  sorry

/-! ### Layer 10: divergence-form operators with bounded measurable coefficients -/

/-- **The Grüter–Widman Green function** (§10.1): for `n ≥ 3`, bounded open `Ω` and measurable
`a` with `λ|ξ|² ≤ a(x)ξ·ξ` and `|η·a(x)ξ| ≤ Λ|η||ξ|`, each `y ∈ Ω` is the pole of a Green
function `g ∈ W^{1,1}_0(Ω)` of `−div(a∇·)` with `0 ≤ g(x) ≤ K|x − y|^{2−n}`, where `K` depends on
`n`, `λ` and `Λ` only. -/
theorem exists_ellipticGreenFunction_le (hn : 3 ≤ n) (lam Lam : ℝ) :
    ∃ K : ℝ, ∀ (Ω : Opens (EuclideanSpace ℝ (Fin n)))
      (a : EuclideanSpace ℝ (Fin n) → Matrix (Fin n) (Fin n) ℝ),
      Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin n))) →
      TauCeti.PDE.UniformlyEllipticOn (Ω : Set (EuclideanSpace ℝ (Fin n))) a lam Lam →
      AEStronglyMeasurable a (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin n)))) →
      ∀ y ∈ Ω, ∃ g : W1p0 (volume : Measure (EuclideanSpace ℝ (Fin n))) Ω 1,
        (∀ φ : EuclideanSpace ℝ (Fin n) → ℝ, ContDiff ℝ (⊤ : ℕ∞) φ → HasCompactSupport φ →
          tsupport φ ⊆ Ω → ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin n))),
            dotProduct (Matrix.mulVec (a x) (W1p.gradient (g : W1p volume Ω 1) x).ofLp)
              (gradient φ x).ofLp = φ y) ∧
        ∀ᵐ x ∂(volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin n)))),
          0 ≤ W1p.value (g : W1p volume Ω 1) x ∧
            W1p.value (g : W1p volume Ω 1) x ≤ K * ‖x - y‖ ^ (2 - (n : ℝ)) := by
  sorry

/-! ### Layer 11: the Martin boundary -/

/-- The Martin kernel `M(x, y) = G_Ω(x, y)/G_Ω(x₀, y)` (§11.1). -/
def martinKernel (Ω : Set (EuclideanSpace ℝ (Fin n))) (x₀ x y : EuclideanSpace ℝ (Fin n)) :
    ℝ≥0∞ :=
  greenFunction Ω x y / greenFunction Ω x₀ y

/-- The Martin boundary: the locally uniform limits of `M(·, y_k)` along sequences leaving every
compact subset of `Ω` (§11.1). -/
def martinBoundary (Ω : Set (EuclideanSpace ℝ (Fin n))) (x₀ : EuclideanSpace ℝ (Fin n)) :
    Set C(Ω, ℝ) :=
  {K | ∃ y : ℕ → EuclideanSpace ℝ (Fin n), (∀ k, y k ∈ Ω) ∧
    (∀ C, IsCompact C → C ⊆ Ω → ∀ᶠ k in atTop, y k ∉ C) ∧
    TendstoLocallyUniformly (fun k (x : Ω) => (martinKernel Ω x₀ x (y k)).toReal) K atTop}

/-- A positive harmonic function is minimal when its harmonic minorants `≥ 0` are its multiples
(§11.1). -/
def IsMinimalHarmonic (Ω : Set (EuclideanSpace ℝ (Fin n))) (K : EuclideanSpace ℝ (Fin n) → ℝ) :
    Prop :=
  InnerProductSpace.HarmonicOnNhd K Ω ∧ (∀ x ∈ Ω, 0 < K x) ∧
    ∀ v : EuclideanSpace ℝ (Fin n) → ℝ, InnerProductSpace.HarmonicOnNhd v Ω →
      (∀ x ∈ Ω, 0 ≤ v x ∧ v x ≤ K x) → ∃ c : ℝ, ∀ x ∈ Ω, v x = c * K x

/-- **Martin's representation theorem** (§11.2): a positive harmonic function on a connected
Greenian set is the integral of minimal Martin kernels against a unique finite measure on the
continuous functions on `Ω`, with the topology of locally uniform convergence. -/
theorem exists_unique_martin_representation (hn : 2 ≤ n) {Ω : Set (EuclideanSpace ℝ (Fin n))}
    [MeasurableSpace C(Ω, ℝ)] [BorelSpace C(Ω, ℝ)] (hΩ : IsGreenian Ω) (hconn : IsConnected Ω)
    {x₀ : EuclideanSpace ℝ (Fin n)} (hx₀ : x₀ ∈ Ω)
    {h : EuclideanSpace ℝ (Fin n) → ℝ} (hh : InnerProductSpace.HarmonicOnNhd h Ω)
    (hpos : ∀ x ∈ Ω, 0 < h x) :
    ∃! ν : Measure C(Ω, ℝ), IsFiniteMeasure ν ∧
      ν (martinBoundary Ω x₀ ∩
          {K | ∃ K' : EuclideanSpace ℝ (Fin n) → ℝ, IsMinimalHarmonic Ω K' ∧ ∀ x : Ω, K' x = K x})ᶜ
        = 0 ∧
      ∀ x : Ω, Integrable (fun K : C(Ω, ℝ) => K x) ν ∧ h x = ∫ K, K x ∂ν := by
  sorry

/-- **Positive harmonic functions on the half-space** `{⟪v, x⟫ > 0}` (§11.3): `c x_n` plus the
Poisson integral of a unique measure on the boundary hyperplane. -/
theorem existsUnique_eq_mul_add_integral_halfSpacePoissonKernel (hn : 2 ≤ n)
    (v : {w : EuclideanSpace ℝ (Fin n) // ‖w‖ = 1}) {h : EuclideanSpace ℝ (Fin n) → ℝ}
    (hh : InnerProductSpace.HarmonicOnNhd h {x | 0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ})
    (hpos : ∀ x, 0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ → 0 < h x) :
    ∃! p : ℝ × Measure (EuclideanSpace ℝ (Fin n)), 0 ≤ p.1 ∧
      p.2 {y | ⟪(v : EuclideanSpace ℝ (Fin n)), y⟫_ℝ ≠ 0} = 0 ∧
      ∀ x, 0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ →
        Integrable (fun y => halfSpacePoissonKernel n v x y) p.2 ∧
          h x = p.1 * ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ +
            ∫ y, halfSpacePoissonKernel n v x y ∂p.2 := by
  sorry

/-! ### Layer 12: the exterior Dirichlet problem and Phragmén–Lindelöf theorems -/

/-- **The exterior Dirichlet problem, `n ≥ 3`** (§12.1): the PWB solution with limit `c` at
infinity is `H_{f,0} + c(1 − R̂^K_1)` and tends to `c`, and every bounded harmonic function with the
limits `f` at the regular points has a limit `c'` at infinity and is `H_{f,c'}`. -/
theorem exteriorDirichlet_three_le (hn : 3 ≤ n) {K : Set (EuclideanSpace ℝ (Fin n))}
    (hK : IsCompact K) (hKp : ¬ IsPolar K) {f : EuclideanSpace ℝ (Fin n) → ℝ}
    (hf : ContinuousOn f (frontier Kᶜ)) (c : ℝ) :
    (∀ x ∈ Kᶜ, (upperPWB Kᶜ (fun y => (f y : EReal)) c x).toReal =
      (upperPWB Kᶜ (fun y => (f y : EReal)) 0 x).toReal +
        c * (1 - (balayage Set.univ K (fun _ => 1) x).toReal)) ∧
    Tendsto (fun x => (upperPWB Kᶜ (fun y => (f y : EReal)) c x).toReal)
      (cocompact (EuclideanSpace ℝ (Fin n))) (𝓝 c) ∧
    ∀ u : EuclideanSpace ℝ (Fin n) → ℝ, InnerProductSpace.HarmonicOnNhd u Kᶜ →
      (∃ C, ∀ x ∈ Kᶜ, |u x| ≤ C) →
      (∀ ξ ∈ frontier Kᶜ, ¬ IsThinAt K ξ → Tendsto u (𝓝[Kᶜ] ξ) (𝓝 (f ξ))) →
      ∃ c' : ℝ, Tendsto u (cocompact (EuclideanSpace ℝ (Fin n))) (𝓝 c') ∧
        ∀ x ∈ Kᶜ, (u x : EReal) = upperPWB Kᶜ (fun y => (f y : EReal)) c' x := by
  sorry

/-- **The exterior Dirichlet problem in the plane** (§12.1): the PWB solution does not depend on
the value at infinity and has a limit there, and every bounded harmonic function with the limits
`f` at the regular points is the PWB solution. -/
theorem exteriorDirichlet_two {K : Set (EuclideanSpace ℝ (Fin 2))} (hK : IsCompact K)
    (hKp : ¬ IsPolar K) {f : EuclideanSpace ℝ (Fin 2) → ℝ} (hf : ContinuousOn f (frontier Kᶜ)) :
    (∀ c : ℝ, ∀ x ∈ Kᶜ,
      upperPWB Kᶜ (fun y => (f y : EReal)) c x = upperPWB Kᶜ (fun y => (f y : EReal)) 0 x) ∧
    (∃ L : ℝ, Tendsto (fun x => (upperPWB Kᶜ (fun y => (f y : EReal)) 0 x).toReal)
      (cocompact (EuclideanSpace ℝ (Fin 2))) (𝓝 L)) ∧
    ∀ u : EuclideanSpace ℝ (Fin 2) → ℝ, InnerProductSpace.HarmonicOnNhd u Kᶜ →
      (∃ C, ∀ x ∈ Kᶜ, |u x| ≤ C) →
      (∀ ξ ∈ frontier Kᶜ, ¬ IsThinAt K ξ → Tendsto u (𝓝[Kᶜ] ξ) (𝓝 (f ξ))) →
      ∀ x ∈ Kᶜ, (u x : EReal) = upperPWB Kᶜ (fun y => (f y : EReal)) 0 x := by
  sorry

/-- `A` is thin at infinity when its image under the inversion `x ↦ x/|x|²` is thin at `0`
(§12.2). -/
def IsThinAtInfty (A : Set (EuclideanSpace ℝ (Fin n))) : Prop :=
  IsThinAt (EuclideanGeometry.inversion (0 : EuclideanSpace ℝ (Fin n)) 1 '' (A \ {0})) 0

/-- **Phragmén–Lindelöf for bounded subharmonic functions** (§12.2): when the complement is not
thin at infinity (`n ≥ 3`) or not polar (`n = 2`), a subharmonic function bounded above with
`limsup ≤ 0` at the frontier outside a polar set is `≤ 0`. -/
theorem phragmenLindelof_of_not_isThinAtInfty {Ω : Set (EuclideanSpace ℝ (Fin n))}
    (hΩ : IsOpen Ω) (hc : (3 ≤ n ∧ ¬ IsThinAtInfty Ωᶜ) ∨ (n = 2 ∧ ¬ IsPolar Ωᶜ))
    {s : EuclideanSpace ℝ (Fin n) → EReal} (hs : IsSubharmonicOn s Ω)
    (hbdd : ∃ M : ℝ, ∀ x ∈ Ω, s x ≤ M)
    {P : Set (EuclideanSpace ℝ (Fin n))} (hP : IsPolar P)
    (hbd : ∀ ξ ∈ frontier Ω \ P, limsup s (𝓝[Ω] ξ) ≤ 0) : ∀ x ∈ Ω, s x ≤ 0 := by
  sorry

/-- **Phragmén–Lindelöf on the half-space** (§12.2): a subharmonic function with `limsup ≤ 0` at
the boundary and `liminf_{r→∞} M(r)/r ≤ 0` is `≤ 0`. -/
theorem phragmenLindelof_halfSpace (hn : 2 ≤ n)
    (v : {w : EuclideanSpace ℝ (Fin n) // ‖w‖ = 1}) {s : EuclideanSpace ℝ (Fin n) → EReal}
    (hs : IsSubharmonicOn s {x | 0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ})
    (hbd : ∀ ξ ∈ frontier {x | 0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ},
      limsup s (𝓝[{x | 0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ}] ξ) ≤ 0)
    (hgrowth : ∀ ε > (0 : ℝ), ∃ᶠ r in atTop,
      ∀ x ∈ sphere (0 : EuclideanSpace ℝ (Fin n)) r,
        0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ → s x ≤ ((ε * r : ℝ) : EReal)) :
    ∀ x, 0 < ⟪(v : EuclideanSpace ℝ (Fin n)), x⟫_ℝ → s x ≤ 0 := by
  sorry

end TauCetiRoadmap.CapacityAndFinePotentialTheory
