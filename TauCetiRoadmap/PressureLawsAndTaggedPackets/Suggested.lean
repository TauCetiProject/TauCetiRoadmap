module

import Mathlib.Analysis.Analytic.Order
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.NumberTheory.Harmonic.EulerMascheroni
import Mathlib.NumberTheory.NumberField.Discriminant.Defs
import Mathlib.NumberTheory.NumberField.InfinitePlace.TotallyRealComplex
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.FractionalIdeal.Norm
import Mathlib.RingTheory.Ideal.Norm.AbsNorm
import TauCeti.NumberTheory.LFunctions.Data.DedekindZeta
import TauCeti.NumberTheory.LFunctions.Zeros.Completion.Basic
import TauCeti.NumberTheory.LFunctions.Zeros.RiemannHypotheses.HalfPlane

/-!
# Pressure laws and tagged packets: target signatures

**This file is not the roadmap.** The definitive document is `README.md`; this file states the
roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need.

Stated here:

* Layer 3: the completed zeta function `xi K` of a number field, built from the theta weight on
  pairs (fractional ideal, archimedean logarithms) pushed forward by the degree, is `2^(−n)` times
  the entire completion of `dedekindZetaData K` (§3.4); its zeros lie on `Re s = 1/2` exactly when
  the extended Riemann hypothesis for `K` holds (§3.5); and the explicit formula for indicator
  weights (§3.7).
* Layer 4: the four-corner kernel of a short band over a totally complex field is `2n` times the
  target (§4.3), and the zero criterion by the growth of four-corner kernels (§4.4).
* Layer 5: a shadow places the zeros of `xi ℚ` and `xi K` on the line (§5.4), and a shadow has
  nonnegative height (§5.6).

Not statable at the pins:

* destruction (§5.8): under WAPI (the world rules and the tag rule, §2.1), every setup over a
  number field satisfying the pressure laws, harvest and rebates has caps and turns the coarse
  input into calibration and the prime count `P(1/2)`. It lacks the carriers of Layers 1 and 2:
  scenes and frames with their cells (§1.1), signal models over `ℂ_p` (§1.3), rings of two-sided
  ghost sequences (§1.4), worlds (§1.5), tests, flows and the flow laws (§§1.6–1.8), setups of
  desks and batches (§§1.9–1.10), and the interfaces of Layer 2. The same carriers are missing for
  caps from the pressure laws and rebates (§2.13), the merge inequality (`Coarse ⇒ Fade`, §5.2),
  shadows from fading (§5.5) and calibration (§5.7).
-/

noncomputable section

open Complex NumberField NumberField.InfinitePlace MeasureTheory Filter Module
open TauCeti.LFunctions
open scoped nonZeroDivisors ENNReal

namespace TauCetiRoadmap.PressureLawsAndTaggedPackets

/-! ## Layer 1: frames, worlds, flows and desks -/

/-- A band: a pair `(a, b)` of reals with `0 < a < b`. -/
structure Band where
  /-- The lower end. -/
  a : ℝ
  /-- The upper end. -/
  b : ℝ
  /-- The lower end is positive. -/
  pos : 0 < a
  /-- The lower end is below the upper end. -/
  lt : a < b

namespace Band

/-- The logarithmic width `ℓ_b = log(b/a)` of a band. -/
def ell (A : Band) : ℝ := Real.log (A.b / A.a)

/-- The mass `μ_b = 1/a − 1/b` of a band. -/
def mu (A : Band) : ℝ := A.a⁻¹ - A.b⁻¹

/-- The dilate `e^i·A = (e^i a, e^i b)` of a band. -/
def shift (A : Band) (i : ℝ) : Band :=
  ⟨Real.exp i * A.a, Real.exp i * A.b, mul_pos (Real.exp_pos i) A.pos,
    mul_lt_mul_of_pos_left A.lt (Real.exp_pos i)⟩

/-- The edge `(a⁻¹ log a⁻¹ − b⁻¹ log b⁻¹ − μ_b log μ_b)/2` of a band (§1.11). -/
def edge (A : Band) : ℝ :=
  (A.a⁻¹ * Real.log A.a⁻¹ - A.b⁻¹ * Real.log A.b⁻¹ - A.mu * Real.log A.mu) / 2

end Band

/-- The reference band `(1, 3/2)`. -/
def refBand : Band := ⟨1, 3 / 2, one_pos, by norm_num⟩

/-- The target of a band over a number field `K` of degree `n` (§1.11):
`μ_b((R_K − log 2π − γ)/2 + ℓ_b/n) + edge(b)`, with `R_K = log abs(d_K)/n`. -/
def target (K : Type*) [Field K] [NumberField K] (A : Band) : ℝ :=
  A.mu * ((Real.log |(discr K : ℝ)| / finrank ℚ K - Real.log (2 * Real.pi) -
      Real.eulerMascheroniConstant) / 2 + A.ell / finrank ℚ K) + A.edge

/-! ## Layer 3: the completed zeta function of a number field as a measure -/

section Zeta

variable (K : Type*) [Field K] [NumberField K]

/-- The degree of a point `(J, y)`, a nonzero fractional ideal `J` with a real coordinate `y_w` at
each infinite place `w` (§3.1): `(1/2) log abs(d_K) + log N(J) + Σ_w m_w y_w`, where `m_w` is `1`
at a real and `2` at a complex place. -/
def deg (J : (FractionalIdeal (𝓞 K)⁰ K)ˣ) (y : InfinitePlace K → ℝ) : ℝ :=
  Real.log |(discr K : ℝ)| / 2 +
    Real.log (FractionalIdeal.absNorm (J : FractionalIdeal (𝓞 K)⁰ K) : ℝ) +
      ∑ w, (w.mult : ℝ) * y w

open Classical in
/-- The theta weight of a point (§3.1): `exp(−π Σ_w m_w e^(2 y_w))` when `𝒪_K ⊆ J`, and `0`
otherwise. -/
def thetaWeight (J : (FractionalIdeal (𝓞 K)⁰ K)ˣ) (y : InfinitePlace K → ℝ) : ℝ≥0∞ :=
  if (1 : FractionalIdeal (𝓞 K)⁰ K) ≤ J then
    ENNReal.ofReal (Real.exp (-Real.pi * ∑ w, (w.mult : ℝ) * Real.exp (2 * y w)))
  else 0

/-- The orbit sum `Θ*(J, y) = Σ_(x ∈ K^×) Θ(J/(x), y + (log abs(x)_w)_w)` of the theta weight under
the moves of `K^×` (§3.1). -/
def thetaSum (J : (FractionalIdeal (𝓞 K)⁰ K)ˣ) (y : InfinitePlace K → ℝ) : ℝ≥0∞ :=
  ∑' x : Kˣ, thetaWeight K (J / toPrincipalIdeal (𝓞 K) K x) fun w ↦ y w + Real.log (w x)

/-- The charge of `K` (§3.2): the image under the degree of the measure on points with density the
theta weight, the points carrying, for each nonzero fractional ideal, Lebesgue measure on
`ℝ^(infinite places)`. -/
def charge : Measure ℝ :=
  Measure.sum fun J : (FractionalIdeal (𝓞 K)⁰ K)ˣ ↦
    (volume.withDensity (thetaWeight K J)).map (deg K J)

/-- The Haar part of `K` (§3.2): the image under the degree of the measure on points with density
`Θ/Θ*`. -/
def haar : Measure ℝ :=
  Measure.sum fun J : (FractionalIdeal (𝓞 K)⁰ K)ˣ ↦
    (volume.withDensity fun y ↦ thetaWeight K J y / thetaSum K J y).map (deg K J)

/-- The pole `pole_K = haar_K([0, 1])` (§3.2). -/
def pole : ℝ := (haar K (Set.Icc 0 1)).toReal

/-- The ray `ray_K(s) = ∫_[0,∞) e^(st) dcharge_K(t)` (§3.2). -/
def ray (s : ℂ) : ℂ := ProbabilityTheory.complexMGF id ((charge K).restrict (Set.Ici 0)) s

/-- The completed zeta function in measure form (§3.2):
`ξ_K(s) = pole_K + s(s − 1)(ray_K(s) + ray_K(1 − s))`. -/
def xi (s : ℂ) : ℂ := pole K + s * (s - 1) * (ray K s + ray K (1 - s))

/-- The spectrum of `K` (§3.2): the zeros of `xi K`, each zero `z` repeated
`analyticOrderNatAt (xi K) z` times. -/
abbrev Spectrum : Type := Σ z : ℂ, Fin (analyticOrderNatAt (xi K) z)

/-- The statement `Z(K)` (§3.2): every zero of `xi K` has real part `1/2`. -/
def ZerosOnLine : Prop := ∀ s : ℂ, xi K s = 0 → s.re = 1 / 2

/-- The archimedean term of the explicit formula (§3.7):
`arch_k(x) = k(1 − x + x log x) − Σ_(j≥0) (1 − x^(k(j+1)+1))/((j + 1)(k(j + 1) + 1))`. -/
def arch (k : ℕ) (x : ℝ) : ℝ :=
  k * (1 - x + x * Real.log x) -
    ∑' j : ℕ, (1 - x ^ (k * (j + 1) + 1)) / ((j + 1) * (k * (j + 1) + 1) : ℝ)

/-- The prime ramps `ramps_K(x) = Σ_(𝔭, j≥1) log N𝔭 · max(N𝔭^(−j) − x, 0)` over the maximal ideals
`𝔭` of `𝒪_K` (§3.7). -/
def ramps (x : ℝ) : ℝ :=
  ∑' q : {P : Ideal (𝓞 K) // P.IsMaximal} × ℕ,
    Real.log (Ideal.absNorm q.1.1 : ℝ) * max (((Ideal.absNorm q.1.1 : ℝ) ^ (q.2 + 1))⁻¹ - x) 0

/-- **The completed zeta function as a measure** (§3.4). For every number field `K` of degree `n`,
`ξ_K` equals `2^(−n)` times the entire completion of the Dedekind zeta record
`dedekindZetaData K`; in particular `ξ_K` is entire. -/
theorem xi_eq_entireCompletion :
    xi K = fun s ↦ ((2 : ℂ) ^ finrank ℚ K)⁻¹ * (dedekindZetaData K).entireCompletion s := by
  sorry

/-- **The zeros of `ξ_K`** (§3.5). Every zero of `ξ_K` lies on `Re s = 1/2` if and only if the
extended Riemann hypothesis holds for `K`. -/
theorem zerosOnLine_iff_extendedRiemannHypothesis :
    ZerosOnLine K ↔ NumberField.ExtendedRiemannHypothesis K := by
  sorry

/-- **The explicit formula for indicator weights** (§3.7). For every number field `K` and
`0 < x ≤ 1`, the sum over the spectrum of `(x^z + x^(1−z) − 1 − x)/(2z(1 − z))` converges
absolutely to
`(1 − x) log x + (nγ/2 − C_K)(1 − x) + (r₁/2) arch₂(x) + r₂ arch₁(x) + ramps_K(x)`, where
`C_K = (1/2) log abs(d_K) − (r₁/2) log π − r₂ log 2π`. -/
theorem explicit_formula {x : ℝ} (hx₀ : 0 < x) (hx₁ : x ≤ 1) :
    HasSum (fun w : Spectrum K ↦
        ((x : ℂ) ^ w.1 + (x : ℂ) ^ (1 - w.1) - 1 - x) / (2 * w.1 * (1 - w.1)))
      (((1 - x) * Real.log x +
          (finrank ℚ K * Real.eulerMascheroniConstant / 2 -
            (Real.log |(discr K : ℝ)| / 2 - nrRealPlaces K / 2 * Real.log Real.pi -
              nrComplexPlaces K * Real.log (2 * Real.pi))) * (1 - x) +
          nrRealPlaces K / 2 * arch 2 x + nrComplexPlaces K * arch 1 x + ramps K x : ℝ) : ℂ) := by
  sorry

end Zeta

/-! ## Layer 4: four-corner kernels and a zero criterion -/

section Kernels

variable (K : Type*) [Field K] [NumberField K]

/-- The glass function (§4.1):
`glass_K(x, y) = Re Σ (x^z y^(1−z) − (x + y)/2)/(z(1 − z))` over the spectrum. -/
def glass (x y : ℝ) : ℝ :=
  (∑' w : Spectrum K, ((x : ℂ) ^ w.1 * (y : ℂ) ^ (1 - w.1) - (x + y) / 2) / (w.1 * (1 - w.1))).re

/-- The four-corner kernel (§4.1): with `(a′, b′) = e^i·A` and `(a″, b″) = e^j·B`,
`e^((i+j)/2)[glass(1/a′, 1/a″) − glass(1/b′, 1/a″) − glass(1/a′, 1/b″) + glass(1/b′, 1/b″)]`. -/
def kernel (A B : Band) (i j : ℝ) : ℝ :=
  Real.exp ((i + j) / 2) *
    (glass K (A.shift i).a⁻¹ (B.shift j).a⁻¹ - glass K (A.shift i).b⁻¹ (B.shift j).a⁻¹ -
      glass K (A.shift i).a⁻¹ (B.shift j).b⁻¹ + glass K (A.shift i).b⁻¹ (B.shift j).b⁻¹)

/-- **Kernels of totally complex fields on short bands** (§4.3). For a totally complex number
field `K` of degree `n` and a band `A` with `b ≤ 2a`, `kernel_K(A, A; 0, 0) = 2n·target_K(A)`. -/
theorem kernel_self_eq_target [IsTotallyComplex K] (A : Band) (hA : A.b ≤ 2 * A.a) :
    kernel K A A 0 0 = 2 * finrank ℚ K * target K A := by
  sorry

/-- **The zero criterion** (§4.4(a)). For every number field `K` and bands `A`, `B`, with
`G(t) = kernel_K(A, B; 0, t)`, the following are equivalent: every zero of `ξ_K` lies on
`Re s = 1/2`; `G` is bounded on `[0, ∞)`; for every `ε > 0` some `C` has `abs(G(t)) ≤ C e^(εt)` for
all large `t`. -/
theorem zerosOnLine_tfae (A B : Band) :
    [ZerosOnLine K, BddAbove ((fun t ↦ |kernel K A B 0 t|) '' Set.Ici 0),
      ∀ ε > 0, ∃ C : ℝ, ∀ᶠ t in atTop, |kernel K A B 0 t| ≤ C * Real.exp (ε * t)].TFAE := by
  sorry

/-- **The one-sided zero criterion** (§4.4(b)). With `G(t) = kernel_K(A, B; 0, t)`, every zero of
`ξ_K` lies on `Re s = 1/2` if, for every `ε > 0`, `G` is bounded above by `C e^(εt)` for all large
`t`, or if `ξ_K` has no real zero and, for every `ε > 0`, `G` is bounded below by `−C e^(εt)` for
all large `t`. -/
theorem zerosOnLine_of_one_sided (A B : Band)
    (hG : (∀ ε > 0, ∃ C : ℝ, ∀ᶠ t in atTop, kernel K A B 0 t ≤ C * Real.exp (ε * t)) ∨
      ((∀ s : ℝ, xi K s ≠ 0) ∧
        ∀ ε > 0, ∃ C : ℝ, ∀ᶠ t in atTop, -(C * Real.exp (ε * t)) ≤ kernel K A B 0 t)) :
    ZerosOnLine K := by
  sorry

end Kernels

/-! ## Layer 5: the merge inequality, shadows and calibration -/

section Shadows

/-- A band `A` lies on the shelf `D` (§5.1): `D ≥ 10`, `1/D ≤ a`, `b ≤ D`, `b − a ≥ 1/D` and
`b ≤ 2a`. -/
structure OnShelf (D : ℝ) (A : Band) : Prop where
  /-- The shelf parameter is at least `10`. -/
  large : 10 ≤ D
  /-- The lower end is at least `1/D`. -/
  lo : D⁻¹ ≤ A.a
  /-- The upper end is at most `D`. -/
  hi : A.b ≤ D
  /-- The band has width at least `1/D`. -/
  gap : D⁻¹ ≤ A.b - A.a
  /-- The band has ratio at most `2`. -/
  ratio : A.b ≤ 2 * A.a

/-- A finite set `t` of positive times has gaps `L` (§5.1): any two points of `{0} ∪ t` are at
least `L` apart. -/
structure Gaps (L : ℝ) (t : Finset ℝ) : Prop where
  /-- Every time is positive. -/
  pos : ∀ i ∈ t, 0 < i
  /-- Two distinct points of `{0} ∪ t` are at least `L` apart. -/
  gap : ∀ i ∈ insert 0 t, ∀ j ∈ t, i < j → L ≤ j - i

/-- A finite set of times is ready for `K` (§5.1) if it has at most one point or the zeros of
`ξ_ℚ` and of `ξ_K` lie on the line. -/
def Ready (K : Type*) [Field K] [NumberField K] (t : Finset ℝ) : Prop :=
  t.card ≤ 1 ∨ (ZerosOnLine ℚ ∧ ZerosOnLine K)

/-- Amplitudes `f` on `{0} ∪ t` with low order `m` and total at most `M` (§5.1). -/
structure Amount (M : ℝ) (t : Finset ℝ) (m : ℕ) (f : ℝ → ℝ) : Prop where
  /-- The low order is positive. -/
  pos : 0 < m
  /-- The amplitude at time `0` is the low order. -/
  low : f 0 = m
  /-- At a time `i` of `t` the amplitude lies in `[2e^(−i/10), 1]`. -/
  high : ∀ i ∈ t, 2 * Real.exp (-i / 10) ≤ f i ∧ f i ≤ 1
  /-- The amplitudes on `{0} ∪ t` sum to at most `M`. -/
  total : ∑ i ∈ insert 0 t, f i ≤ M

/-- A hue for `K` (§5.1): a real `c` with `−1/n_K ≤ c ≤ 1`. -/
def Hue (K : Type*) [Field K] [NumberField K] (c : ℝ) : Prop :=
  -((finrank ℚ K : ℝ)⁻¹) ≤ c ∧ c ≤ 1

/-- The band at time `i` (§5.1): `A` at `0` and the reference band elsewhere. -/
def bandAt (A : Band) (i : ℝ) : Band := if i = 0 then A else refBand

/-- The kernel of a pair of times (§5.1): `ping_K(A; i, j) = kernel_K(A_i, A_j; i, j)`. -/
def ping (K : Type*) [Field K] [NumberField K] (A : Band) (i j : ℝ) : ℝ :=
  kernel K (bandAt A i) (bandAt A j) i j

/-- The ideal pairing of hues `c` (§5.1):
`c_i c_j ping_K(A; i, j) + (1 − c_i c_j) ping_ℚ(A; i, j)`. -/
def ideal (K : Type*) [Field K] [NumberField K] (A : Band) (c : ℝ → ℝ) (i j : ℝ) : ℝ :=
  c i * c j * ping K A i j + (1 - c i * c j) * ping ℚ A i j

/-- The energy `Σ_(i∈t) f(i)²·i` (§5.1). -/
def energy (t : Finset ℝ) (f : ℝ → ℝ) : ℝ := ∑ i ∈ t, f i ^ 2 * i

/-- The pair sum `Σ_(i<j in {0}∪t) f(i) f(j) r(i, j)` (§5.1). -/
def pairSum (t : Finset ℝ) (f : ℝ → ℝ) (r : ℝ → ℝ → ℝ) : ℝ :=
  ∑ p ∈ ((insert 0 t) ×ˢ (insert 0 t)).filter (fun p ↦ p.1 < p.2), f p.1 * f p.2 * r p.1 p.2

/-- The low diagonal `down_K(A, m) = m² kernel_K(A, A; 0, 0)/2` (§5.3). -/
def down (K : Type*) [Field K] [NumberField K] (A : Band) (m : ℕ) : ℝ :=
  (m : ℝ) ^ 2 * kernel K A A 0 0 / 2

/-- A shadow of height `H` (§5.3): `A` lies on the shelf `D`, `m > 0`, and for all `M ≥ 0` and
`η > 0` there are `C ≥ 0` and `L ≥ 1` such that every ready `t` with gaps `L`, every amplitude `f`
with `Amount M t m f` and all hues `c` on `{0} ∪ t` satisfy
`0 ≤ down_K(A, m) + H + C·energy(t, f) + pairSum(t, f, ideal_K(A, c)) + η`. -/
structure Shadow (K : Type*) [Field K] [NumberField K] (D : ℝ) (A : Band) (m : ℕ) (H : ℝ) :
    Prop where
  /-- The band lies on the shelf `D`. -/
  shelf : OnShelf D A
  /-- The low order is positive. -/
  low : 0 < m
  /-- The lower bound for every ready family of times with gaps `L`, amplitudes and hues. -/
  law : ∀ M η : ℝ, 0 ≤ M → 0 < η → ∃ C L : ℝ, 0 ≤ C ∧ 1 ≤ L ∧
    ∀ (t : Finset ℝ) (f : ℝ → ℝ), Gaps L t → Ready K t → Amount M t m f →
      ∀ c : ℝ → ℝ, (∀ i ∈ insert 0 t, Hue K (c i)) →
        0 ≤ down K A m + H + C * energy t f + pairSum t f (ideal K A c) + η

/-- **Shadows place the zeros on the line** (§5.4). For every number field `K`, a shadow of `K`
places the zeros of `ξ_ℚ` and of `ξ_K` on `Re s = 1/2`. -/
theorem Shadow.zerosOnLine {K : Type*} [Field K] [NumberField K] {D H : ℝ} {A : Band} {m : ℕ}
    (h : Shadow K D A m H) : ZerosOnLine ℚ ∧ ZerosOnLine K := by
  sorry

/-- **Shadows have nonnegative height** (§5.6). For every number field `K`, every shadow of `K` has
height `H ≥ 0`. -/
theorem Shadow.height_nonneg {K : Type*} [Field K] [NumberField K] {D H : ℝ} {A : Band} {m : ℕ}
    (h : Shadow K D A m H) : 0 ≤ H := by
  sorry

end Shadows

end TauCetiRoadmap.PressureLawsAndTaggedPackets
