module

import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Probability.Distributions.Gaussian.Multivariate
import TauCeti.Probability.Distributions.MultivariateT.Basic

/-!
# Pressure laws and tagged packets, part IV: target signatures

**This file is not the roadmap.** The definitive document is `README.md`; this file states the
roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with
`sorry`, together with the few definitions they need.

Stated here:

* Layer 3: sources of periods (§3.5(b)), the periods `D·log p` over a cofinite set of primes as a
  source (§3.5(b)), and the recurrence over periods (§3.5(e)): for a source and a colouring of the
  large reals by a finite set, one colour and one period carry, above every bound, finitely many
  points of that colour whose windows of a given length cover the line modulo the period. This is
  the step of the harvest that replaces Chebotarev's density theorem.
* Layer 5: the angular measure on the slopes `ℝ^ι` is the slope law of the standard Gaussian of
  `ℝ^({∗} ⊔ ι)` tilted by `√(2π)·max(p_∗, 0)` (§5.10(b)); it is the multivariate t law with two
  degrees of freedom and scale matrix `I/2`, and its constant is `Γ((d+2)/2)/π^(d/2)` (§5.10(g));
  and the angular measure of every set of slopes cut out by finitely many linear forms is
  `√(2π)` times the Gaussian integral of `p_∗` over the open chamber of the forms, the chamber
  weight of the normals of a sector (§5.10(h)).

Not statable at the pins. Each lacks the carriers of the roadmaps it builds on, none of which is
in Mathlib or Tau Ceti: scenes, frames and cells, worlds, tests, flows and the flow laws, setups
and desks, and the interface classes Probing, Grading, Angular, Sensors, Laws, Harvest, Rebates,
Gaussian and Destruction (PressureLawsAndTaggedPackets Layers 1 and 2); configurations and costs
over a scene (PressureLawsAndTaggedPacketsPartII §§1.2–1.3); arenas, Frobenius elements at a
place, Witt prisms, the prism statement and the world and tag rules
(PressureLawsAndTaggedPacketsPartIII).

* the pressure laws (§2.12): for `K` Galois over `ℚ`, a scene `S` and costs `C` over `(S, K)`
  with arenas, some setup over `(K, S)` has Laws, namely the setup of a kit of `C` with an estate;
  and the four classes for the setup of a kit with an estate (§2.3). They lack, besides the
  carriers above, the reels, stations, kits and estates of §2.2, which are built on them;
* the harvest (§3.6): every setup over a Galois field with Laws has Harvest;
* the rebates (§3.7): every setup whose flow satisfies the flow laws and which has Probing has
  Rebates;
* the Gaussian coupons (§4.9): every setup with Sensors over a number field has Gaussian, with the
  constant `2(r_K + p)` at a place `(p, ι)` with residues in `ℤ/p`; it lacks also the radius
  `r_K` of PressureLawsAndTaggedPackets §2.12;
* every interface for the setup of a kit (§4.12): Laws, Harvest, Rebates and Gaussian, and
  Destruction;
* fresh sector desks (§5.11): for every kit with an estate the desk of the fresh sector station
  of a sector `K` on `α` has height `0` and entropy `mass(K)·log #α`. It lacks the kits and
  stations of §2.2 and the desks, heights and entropies of PressureLawsAndTaggedPackets §1.9;
* mass as the chamber weight of the normals in the momentum space of a frame (§5.10(f)): it
  lacks the frames and charts of PressureLawsAndTaggedPackets §1.1 and the weight of its §2.4.
  Its content in `Mom ι` is stated below as `angular_cutOut` (§5.10(h)).
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Real

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

/-! ## Layer 3: primes in windows, recurrence over periods, harvest and rebates -/

/-- A source of periods on a set `A` (§3.5(b)): positive periods `p a` such that, for every
`δ > 0`, every large real `t` lies within `δ` of some period. -/
def IsPeriodSource {A : Type*} (p : A → ℝ) : Prop :=
  (∀ a, 0 < p a) ∧ ∀ δ : ℝ, 0 < δ → ∀ᶠ t in atTop, ∃ a, |p a - t| ≤ δ

/-- §3.5(b): for `D > 0` and a set `G` of primes that contains all but finitely many primes, the
periods `D·log p`, `p ∈ G`, form a source; the input is the prime number theorem. -/
theorem isPeriodSource_mul_log {D : ℝ} (hD : 0 < D) (G : Set ℕ) (hG : ∀ p ∈ G, p.Prime)
    (hcofin : {p : ℕ | p.Prime ∧ p ∉ G}.Finite) :
    IsPeriodSource (fun p : G => D * Real.log (p : ℕ)) := by
  sorry

/-- §3.5(e), the recurrence over periods: for a source `p` of periods on `A`, a colouring of the
reals by a finite set `I` (a relation `colour t i`, "`t` has colour `i`") under which every large
real has some colour, and `δ > 0`, there are a colour `i`, a period `p a` and a finite index set
`Fin n` such that for every `M` some points `f j ≥ M`, all of colour `i`, have windows
`(f j, f j + δ)` that cover the line modulo `p a`. -/
theorem exists_colour_period_cover {A : Type*} {p : A → ℝ} (hp : IsPeriodSource p)
    {I : Type*} [Finite I] (colour : ℝ → I → Prop) (hcol : ∀ᶠ t in atTop, ∃ i, colour t i)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ (i : I) (a : A) (n : ℕ), ∀ M : ℝ, ∃ f : Fin n → ℝ,
      (∀ j, M ≤ f j ∧ colour (f j) i) ∧
        ∀ x : ℝ, ∃ j, ∃ k : ℤ, x + k * p a ∈ Set.Ioo (f j) (f j + δ) := by
  sorry

/-! ## Layer 5: slope sectors, their mass and fresh sector desks -/

/-- The momentum space `Mom = ℝ^({∗} ⊔ ι)` of §5.10, the extra coordinate `∗` being `none`. -/
abbrev Mom (ι : Type*) := EuclideanSpace ℝ (Option ι)

/-- `dir x = (1, x)`: the point of `Mom ι` over the slope `x` at height `p_∗ = 1` (§5.10). -/
def dir {ι : Type*} (x : EuclideanSpace ℝ ι) : Mom ι :=
  WithLp.toLp 2 fun o => o.elim 1 fun i => x i

/-- `slopeOf p = (p_i / p_∗)_i`, the slope of `p` (§5.10); at `p_∗ = 0` it is the junk value
`0`. -/
def slopeOf {ι : Type*} (p : Mom ι) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i => p (some i) / p none

/-- The angular constant `c_d = ∫_0^∞ (r/√(2π))^(d+1)·(2π)^(−(d+1)/2)·e^(−r²/(4π)) dr`,
`d = #ι` (Conventions and §5.10). -/
def angularConst (ι : Type*) [Fintype ι] : ℝ :=
  ∫ r in Set.Ioi (0 : ℝ), (r / √(2 * π)) ^ (Fintype.card ι + 1) *
    (2 * π) ^ (-((Fintype.card ι : ℝ) + 1) / 2) * Real.exp (-r ^ 2 / (4 * π))

/-- The angular measure on the slopes (§5.10): Lebesgue measure with density
`c_d / ‖dir x‖^(d+2)`. -/
def angular (ι : Type*) [Fintype ι] : Measure (EuclideanSpace ℝ ι) :=
  volume.withDensity fun x => ENNReal.ofReal (angularConst ι / ‖dir x‖ ^ (Fintype.card ι + 2))

/-- The set of slopes cut out by a finite set `A` of linear forms on `Mom ι`:
`{x | a (dir x) ≤ 0 for a ∈ A}` (§5.10). A sector is such a set that is compact with nonempty
interior. -/
def cutOut {ι : Type*} (A : Finset (StrongDual ℝ (Mom ι))) : Set (EuclideanSpace ℝ ι) :=
  {x | ∀ a ∈ A, a (dir x) ≤ 0}

/-- §5.10(b): the angular measure is the law of the slope of the standard Gaussian measure `γ` of
`Mom ι` tilted by `√(2π)·max(p_∗, 0)`: for every measurable `g ≥ 0`,
`∫ g d(angular) = √(2π)·∫ max(p_∗, 0)·g(slope p) dγ(p)`. -/
theorem lintegral_angular {ι : Type*} [Fintype ι] {g : EuclideanSpace ℝ ι → ENNReal}
    (hg : Measurable g) :
    ∫⁻ x, g x ∂angular ι =
      ENNReal.ofReal √(2 * π) *
        ∫⁻ p, ENNReal.ofReal (max (p none) 0) * g (slopeOf p) ∂stdGaussian (Mom ι) := by
  sorry

/-- §5.10(g): `c_d = Γ((d+2)/2)/π^(d/2)`, and the angular measure is the multivariate t law with
location `0`, scale matrix `I/2` and two degrees of freedom (StandardDistributions §11.1). -/
theorem angular_eq_multivariateT (ι : Type*) [Fintype ι] [DecidableEq ι] :
    angularConst ι =
        Real.Gamma (((Fintype.card ι : ℝ) + 2) / 2) / π ^ ((Fintype.card ι : ℝ) / 2) ∧
      angular ι = TauCeti.Probability.multivariateTMeasure 0 ((1 / 2 : ℝ) • 1) 2 := by
  sorry

/-- §5.10(h): for every finite set `A` of linear forms on `Mom ι`, the angular measure of the set
of slopes it cuts out is `√(2π)·∫ q_∗ dγ(q)` over the open chamber
`{q | q_∗ > 0 and a q < 0 for every nonzero a ∈ A}`. For a sector this is the chamber weight of
its normals (PressureLawsAndTaggedPackets §2.4) computed in `Mom ι`. -/
theorem angular_cutOut {ι : Type*} [Fintype ι] (A : Finset (StrongDual ℝ (Mom ι))) :
    angular ι (cutOut A) =
      ENNReal.ofReal √(2 * π) *
        ∫⁻ q in {q : Mom ι | 0 < q none ∧ ∀ a ∈ A, a ≠ 0 → a q < 0},
          ENNReal.ofReal (q none) ∂stdGaussian (Mom ι) := by
  sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV
