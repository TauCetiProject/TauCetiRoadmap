import Mathlib
import TauCeti.Analysis.Contour.Residue.Basic
import TauCeti.Analysis.MellinTransform.Convolution

/-!
# Mellin–Barnes integrals, the Meijer `G`-function and the Fox `H`-function: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the headlines of
the roadmap that carry a Lean name, each with every conclusion the README attaches to it, with
`sorry` proofs and the definitions needed to state them. It is not an exhaustive acceptance test:
the other headlines of the README are targets of the same standing, stated in prose.

Every function is written in the logarithmic variable `w`, with `z = e^w`; on the slit plane the
classical function of `z` is the function at `w = Complex.log z`. A parameter set lists four
groups of pairs `(value, weight)`, all weights positive: `aTop` (numerator factors
`Γ(1 - a - α s)`), `aBot` (denominator factors `Γ(a + α s)`), `bTop` (numerator factors
`Γ(b + β s)`) and `bBot` (denominator factors `Γ(1 - b - β s)`). Reciprocal Gamma factors are
`(Gamma _)⁻¹`, which are entire. The Mellin–Barnes integrand is `K(s) e^{-s w}`, and every line
integral carries the factor `(2π)⁻¹` in front of `∫ dτ` along `s = c + τ i`. Residues are Tau
Ceti's `TauCeti.Contour.residue`.

The Fox `H`-function is the integral over a separating contour, written as the line integral on
`Re s = c` plus the finitely many residues at poles on the wrong side of the line
(`foxHContour`); `foxHLog` takes `c` by `Classical.epsilon` among lines that meet no pole, and
`foxHLog_eq_foxHContour` states that every such line gives the same value. The Meijer `G`-function
is the residue series over the left poles where it converges (`p < q`, or `p = q` and `|z| < 1`),
minus the residue series over the right poles where that converges, and the line integral on
`|z| = 1` when `p = q`.

Prose targets of the README, not stated here: the mirror of `integrableOn_foxHIntegrand_ray`
for rays to `+∞` and of the residue series over the right poles (by `MeijerGParams.inv`); the
examples of 3.4 (one-step corollaries of the residue formula, of `meijerGLog_eq_foxHContour` and of
supplier integrals); the inversion and shift formulas for `H` (the same proof as for `G`); the
Mellin transform of `G` (the case of unit weights of `hasMellin_foxHLog`); the general expansion of
a harmonic sum in the route of README 4.1, a composition of Tau Ceti's harmonic-sum rule, Mathlib's
`mellinInv_mellin_eq` and Tau Ceti's line shift.
-/

noncomputable section

open MeasureTheory Set Filter Complex
open scoped Topology

namespace TauCetiRoadmap.MellinBarnesIntegralsMeijerGAndFoxH

/-! ## Suppliers named in the README -/

#check @Complex.Gamma
#check @Complex.Gamma_mul_Gamma_one_sub
#check @Complex.besselJ
#check @Complex.regularizedHGFun_zero_zero
#check @Complex.integral_boundary_rect_eq_zero_of_differentiableOn
#check @mellinInv
#check @MellinConvergent
#check @mellinInv_mellin_eq
#check @TauCeti.hasMellin_mellinConv


/-! ## Layer 1: Gamma-product kernels -/

/-- README 1.1. Parameters of a Fox `H`-function: four lists of pairs `(value, weight)` with
positive weights. -/
structure FoxHParams where
  /-- `(a_j, α_j)`, `j ≤ n`: numerator factors `Γ(1 - a_j - α_j s)`. -/
  aTop : List (ℂ × ℝ)
  /-- `(a_j, α_j)`, `j > n`: denominator factors `Γ(a_j + α_j s)`. -/
  aBot : List (ℂ × ℝ)
  /-- `(b_j, β_j)`, `j ≤ m`: numerator factors `Γ(b_j + β_j s)`. -/
  bTop : List (ℂ × ℝ)
  /-- `(b_j, β_j)`, `j > m`: denominator factors `Γ(1 - b_j - β_j s)`. -/
  bBot : List (ℂ × ℝ)
  pos : ∀ x ∈ aTop ++ aBot ++ bTop ++ bBot, 0 < x.2

namespace FoxHParams

variable (P : FoxHParams)

/-- README 1.1. The Mellin–Barnes kernel, with reciprocal Gamma factors in the denominator. -/
def foxHKernel (s : ℂ) : ℂ :=
  (P.bTop.map fun x => Gamma (x.1 + x.2 * s)).prod *
    (P.aTop.map fun x => Gamma (1 - x.1 - x.2 * s)).prod *
    (P.bBot.map fun x => (Gamma (1 - x.1 - x.2 * s))⁻¹).prod *
    (P.aBot.map fun x => (Gamma (x.1 + x.2 * s))⁻¹).prod

/-- README 1.1. The integrand `K(s) e^{-s w}` in the logarithmic variable `w`. -/
def foxHIntegrand (w s : ℂ) : ℂ := P.foxHKernel s * cexp (-(s * w))

/-- README 1.1. `Δ`: weights of the numerator factors minus weights of the denominator factors. -/
def delta : ℝ :=
  (P.aTop.map Prod.snd).sum - (P.aBot.map Prod.snd).sum + (P.bTop.map Prod.snd).sum -
    (P.bBot.map Prod.snd).sum

/-- README 1.1. `κ = Σ β_j - Σ α_j`. -/
def kappa : ℝ := ((P.bTop ++ P.bBot).map Prod.snd).sum - ((P.aTop ++ P.aBot).map Prod.snd).sum

/-- README 1.1. The radius `ρ = ∏ β_j^{β_j} / ∏ α_j^{α_j}` of the loop integrals when `κ = 0`. -/
def radius : ℝ :=
  ((P.bTop ++ P.bBot).map fun x => x.2 ^ x.2).prod /
    ((P.aTop ++ P.aBot).map fun x => x.2 ^ x.2).prod

/-- README 1.2. The exponent `γ(σ) = Re(Σ b_j - Σ a_j) + σ κ + (p - q)/2` of `|τ|` on the line
`Re s = σ`. -/
def verticalExponent (σ : ℝ) : ℝ :=
  (((P.bTop ++ P.bBot).map Prod.fst).sum - ((P.aTop ++ P.aBot).map Prod.fst).sum).re +
    σ * P.kappa + (((P.aTop ++ P.aBot).length : ℝ) - (P.bTop ++ P.bBot).length) / 2

/-- README 1.1. The left poles `-(b_j + k)/β_j`, `j ≤ m`, `k ∈ ℕ`. -/
def leftPoles : Set ℂ := {s | ∃ x ∈ P.bTop, ∃ k : ℕ, s = -(x.1 + k) / x.2}

/-- README 1.1. The right poles `(1 - a_j + k)/α_j`, `j ≤ n`, `k ∈ ℕ`. -/
def rightPoles : Set ℂ := {s | ∃ x ∈ P.aTop, ∃ k : ℕ, s = (1 - x.1 + k) / x.2}

/-- README 1.1. The two families of poles are disjoint, so a separating contour exists. -/
def Separated : Prop := Disjoint P.leftPoles P.rightPoles

/-- README 1.1. The vertical line `Re s = c` meets no pole of the kernel. -/
def LineAvoidsPoles (c : ℝ) : Prop := ∀ s ∈ P.leftPoles ∪ P.rightPoles, s.re ≠ c

/-- README 2.3. Concatenation of parameter sets; its kernel is the product of the kernels. -/
def append (Q : FoxHParams) : FoxHParams where
  aTop := P.aTop ++ Q.aTop
  aBot := P.aBot ++ Q.aBot
  bTop := P.bTop ++ Q.bTop
  bBot := P.bBot ++ Q.bBot
  pos x hx := by
    have hP := P.pos x
    have hQ := Q.pos x
    simp only [List.mem_append] at hx hP hQ
    tauto

end FoxHParams

open FoxHParams

/-- README 1.2. Polynomial-exponential bound on vertical strips, away from the poles. -/
theorem exists_norm_foxHKernel_le (P : FoxHParams) {u v η : ℝ} (hη : 0 < η) :
    ∃ C K : ℝ, ∀ s : ℂ, u ≤ s.re → s.re ≤ v → (∀ p ∈ P.leftPoles ∪ P.rightPoles, η ≤ ‖s - p‖) →
      ‖P.foxHKernel s‖ ≤ C * (1 + |s.im|) ^ K * Real.exp (-(Real.pi / 2) * P.delta * |s.im|) := by
  sorry

/-- README 1.2. The exact size of the kernel on a vertical line, as `τ → +∞` and as `τ → -∞`. -/
theorem tendsto_norm_foxHKernel_vertical (P : FoxHParams) (σ : ℝ) :
    ∃ Cp Cm : ℝ, 0 < Cp ∧ 0 < Cm ∧
      Tendsto (fun τ : ℝ => ‖P.foxHKernel (σ + τ * I)‖ /
        (τ ^ P.verticalExponent σ * Real.exp (-(Real.pi / 2) * P.delta * τ))) atTop (𝓝 Cp) ∧
      Tendsto (fun τ : ℝ => ‖P.foxHKernel (σ - τ * I)‖ /
        (τ ^ P.verticalExponent σ * Real.exp (-(Real.pi / 2) * P.delta * τ))) atTop (𝓝 Cm) := by
  sorry

/-- README 1.3. Rule 2: integrability along horizontal rays to `-∞`. -/
theorem integrableOn_foxHIntegrand_ray (P : FoxHParams) {w : ℂ}
    (hw : 0 < P.kappa ∨ (P.kappa = 0 ∧ w.re < Real.log P.radius)) {η σ : ℝ}
    (hη : ∀ p ∈ P.leftPoles ∪ P.rightPoles, p.re ≤ σ → p.im ≠ η) :
    IntegrableOn (fun x : ℝ => P.foxHIntegrand w (x + η * I)) (Iic σ) := by
  sorry

/-! ## Layer 2: the separating contour, the Fox `H`-function and Barnes's second lemma -/

/-- README 2.1. The separating-contour integral built on the line `Re s = c`: the line integral,
plus the residues at the left poles to the right of the line, minus the residues at the right
poles to the left of it. -/
def foxHContour (P : FoxHParams) (c : ℝ) (w : ℂ) : ℂ :=
  (2 * Real.pi)⁻¹ * (∫ τ : ℝ, P.foxHIntegrand w (c + τ * I)) +
    (∑ᶠ s ∈ P.leftPoles ∩ {s | c < s.re}, TauCeti.Contour.residue (P.foxHIntegrand w) s) -
    ∑ᶠ s ∈ P.rightPoles ∩ {s | s.re < c}, TauCeti.Contour.residue (P.foxHIntegrand w) s

/-- README 2.1. A line meeting no pole, chosen once and for all; `foxHLog_eq_foxHContour` shows that
the choice does not matter. -/
def foxHAbscissa (P : FoxHParams) : ℝ := Classical.epsilon fun c : ℝ => P.LineAvoidsPoles c

/-- README 2.1. The Fox `H`-function in the logarithmic variable. Its value is specified for
`|Im w| < πΔ/2` with `Δ > 0` and separated parameters, and unspecified otherwise. -/
def foxHLog (P : FoxHParams) (w : ℂ) : ℂ := foxHContour P (foxHAbscissa P) w

/-- README 2.1. Rule 1 and independence of the contour: on every line meeting no pole the
integrand is integrable, and the separating-contour integral is `foxHLog`. -/
theorem foxHLog_eq_foxHContour (P : FoxHParams) (hP : P.Separated) (hΔ : 0 < P.delta) {w : ℂ}
    (hw : |w.im| < Real.pi / 2 * P.delta) {c : ℝ} (hc : P.LineAvoidsPoles c) :
    Integrable (fun τ : ℝ => P.foxHIntegrand w (c + τ * I)) ∧ foxHLog P w = foxHContour P c w := by
  sorry

/-- README 2.1. `foxHLog` is holomorphic on the strip `|Im w| < πΔ/2`. -/
theorem differentiableOn_foxHLog (P : FoxHParams) (hP : P.Separated) (hΔ : 0 < P.delta) :
    DifferentiableOn ℂ (foxHLog P) {w | |w.im| < Real.pi / 2 * P.delta} := by
  sorry

/-- README 2.2. The Mellin transform of `x ↦ H(w₀ + log x)` on the strip between the two
families of poles. -/
theorem hasMellin_foxHLog (P : FoxHParams) (hΔ : 0 < P.delta) {w₀ : ℂ}
    (hw₀ : |w₀.im| < Real.pi / 2 * P.delta) {s : ℂ} (hl : ∀ p ∈ P.leftPoles, p.re < s.re)
    (hr : ∀ p ∈ P.rightPoles, s.re < p.re) :
    HasMellin (fun x : ℝ => foxHLog P (w₀ + Real.log x)) s (cexp (-(s * w₀)) * P.foxHKernel s) := by
  sorry

/-- README 2.3. The Mellin convolution of two `H`-functions is the `H`-function of the
concatenated parameters. -/
theorem mellinConv_foxHLog (P Q : FoxHParams) (hΔP : 0 < P.delta) (hΔQ : 0 < Q.delta)
    {w₁ w₂ : ℂ} (hw₁ : |w₁.im| < Real.pi / 2 * P.delta) (hw₂ : |w₂.im| < Real.pi / 2 * Q.delta)
    {c : ℝ} (hl : ∀ p ∈ P.leftPoles ∪ Q.leftPoles, p.re < c)
    (hr : ∀ p ∈ P.rightPoles ∪ Q.rightPoles, c < p.re) {x : ℝ} (hx : 0 < x) :
    TauCeti.mellinConv (fun y : ℝ => foxHLog P (w₁ + Real.log y))
        (fun y : ℝ => foxHLog Q (w₂ + Real.log y)) x =
      foxHLog (P.append Q) (w₁ + w₂ + Real.log x) := by
  sorry

/-! ## Layer 3: the Meijer `G`-function -/

/-- README 3.1. Parameters of a Meijer `G`-function: the four groups with unit weights. -/
structure MeijerGParams where
  /-- `a_1, …, a_n`. -/
  aTop : List ℂ
  /-- `a_{n+1}, …, a_p`. -/
  aBot : List ℂ
  /-- `b_1, …, b_m`. -/
  bTop : List ℂ
  /-- `b_{m+1}, …, b_q`. -/
  bBot : List ℂ

namespace MeijerGParams

variable (P : MeijerGParams)

/-- `p`. -/
def p : ℕ := P.aTop.length + P.aBot.length
/-- `q`. -/
def q : ℕ := P.bTop.length + P.bBot.length
/-- `m`. -/
def m : ℕ := P.bTop.length
/-- `n`. -/
def n : ℕ := P.aTop.length

/-- README 3.1. The `G`-parameters as `H`-parameters with unit weights. -/
def toFoxH : FoxHParams where
  aTop := P.aTop.map fun a => (a, (1 : ℝ))
  aBot := P.aBot.map fun a => (a, (1 : ℝ))
  bTop := P.bTop.map fun b => (b, (1 : ℝ))
  bBot := P.bBot.map fun b => (b, (1 : ℝ))
  pos x hx := by
    simp only [List.mem_append, List.mem_map] at hx
    rcases hx with ((⟨y, -, rfl⟩ | ⟨y, -, rfl⟩) | ⟨y, -, rfl⟩) | ⟨y, -, rfl⟩ <;> exact one_pos

/-- README 3.3. The parameters of `G(1/z)`: `a ↦ 1 - b`, `b ↦ 1 - a`, with `m` and `n`
exchanged. -/
def inv : MeijerGParams :=
  ⟨P.bTop.map (1 - ·), P.bBot.map (1 - ·), P.aTop.map (1 - ·), P.aBot.map (1 - ·)⟩

/-- README 3.3. All parameters shifted by `σ`. -/
def shift (σ : ℂ) : MeijerGParams :=
  ⟨P.aTop.map (· + σ), P.aBot.map (· + σ), P.bTop.map (· + σ), P.bBot.map (· + σ)⟩

/-- README 3.1. The set of `w` on which `G` is holomorphic: all of `ℂ` when `p ≠ q`; when `p = q`,
the half-planes `Re w ≠ 0` and the strip `|Im w| < (m + n - p)π`. -/
def domain : Set ℂ :=
  {w | P.p ≠ P.q ∨ w.re ≠ 0 ∨ |w.im| < Real.pi * ((P.m + P.n : ℝ) - P.p)}

/-- README 3.2. The coefficient of the `k`-th term of the residue formula, in the regularized
form: `∏_{j ≠ k} π / sin π(b_j - b_k) · ∏_{j ≤ n} Γ(1 + b_k - a_j) / ∏_{j > n} Γ(a_j - b_k)`. -/
def residueCoeff (k : Fin P.bTop.length) : ℂ :=
  ((P.bTop.eraseIdx k).map fun b =>
      (Real.pi : ℂ) / Complex.sin (Real.pi * (b - P.bTop.get k))).prod *
    (P.aTop.map fun a => Gamma (1 + P.bTop.get k - a)).prod *
    (P.aBot.map fun a => (Gamma (a - P.bTop.get k))⁻¹).prod

/-- README 3.2. Top parameters `1 + b_k - a_j` of the `k`-th hypergeometric function. -/
def residueUpper (k : Fin P.bTop.length) : Multiset ℂ :=
  (((P.aTop ++ P.aBot).map fun a => 1 + P.bTop.get k - a : List ℂ) : Multiset ℂ)

/-- README 3.2. Bottom parameters `1 + b_k - b_j`, `j ≠ k`, of the `k`-th hypergeometric
function. -/
def residueLower (k : Fin P.bTop.length) : Multiset ℂ :=
  (((P.bTop.eraseIdx k ++ P.bBot).map fun b => 1 + P.bTop.get k - b : List ℂ) : Multiset ℂ)

end MeijerGParams

open MeijerGParams

/-- README 3.1. The Meijer `G`-function in the logarithmic variable: the residue series over the
left poles when `p < q`, or `p = q` and `Re w < 0`; minus the residue series over the right poles
when `p > q`, or `p = q` and `Re w > 0`; and the separating-contour integral when `p = q` and
`Re w = 0`. -/
def meijerGLog (P : MeijerGParams) (w : ℂ) : ℂ :=
  if P.p < P.q ∨ (P.p = P.q ∧ w.re < 0) then
    ∑' s : P.toFoxH.leftPoles, TauCeti.Contour.residue (P.toFoxH.foxHIntegrand w) s
  else if P.q < P.p ∨ (P.p = P.q ∧ 0 < w.re) then
    -∑' s : P.toFoxH.rightPoles, TauCeti.Contour.residue (P.toFoxH.foxHIntegrand w) s
  else foxHLog P.toFoxH w

/-- README 3.1. The loop from `-∞ - iη` to `σ - iη`, up to `σ + iη` and back to `-∞ + iη`. -/
def foxHLoop (P : FoxHParams) (σ η : ℝ) (w : ℂ) : ℂ :=
  (2 * Real.pi * I)⁻¹ * ((∫ x in Iic σ, P.foxHIntegrand w (x - η * I)) +
    I * (∫ y in -η..η, P.foxHIntegrand w (σ + y * I)) - ∫ x in Iic σ, P.foxHIntegrand w (x + η * I))

/-- README 3.1. The residue series over the left poles converges absolutely. -/
theorem hasSum_meijerGLog (P : MeijerGParams) (hP : P.toFoxH.Separated) {w : ℂ}
    (hw : P.p < P.q ∨ (P.p = P.q ∧ w.re < 0)) :
    HasSum (fun s : P.toFoxH.leftPoles => TauCeti.Contour.residue (P.toFoxH.foxHIntegrand w) s)
      (meijerGLog P w) := by
  sorry

/-- README 3.1. The loop form: the loop integral around all left poles is `G`. -/
theorem meijerGLog_eq_foxHLoop (P : MeijerGParams) (hP : P.toFoxH.Separated) {w : ℂ}
    (hw : P.p < P.q ∨ (P.p = P.q ∧ w.re < 0)) {σ η : ℝ} (hη : 0 < η)
    (hL : ∀ s ∈ P.toFoxH.leftPoles, s.re < σ ∧ |s.im| < η)
    (hR : ∀ s ∈ P.toFoxH.rightPoles, σ < s.re ∨ η < |s.im|) :
    IntegrableOn (fun x : ℝ => P.toFoxH.foxHIntegrand w (x - η * I)) (Iic σ) ∧
      IntegrableOn (fun x : ℝ => P.toFoxH.foxHIntegrand w (x + η * I)) (Iic σ) ∧
      meijerGLog P w = foxHLoop P.toFoxH σ η w := by
  sorry

/-- README 3.1. Agreement of the contours: in the sector `|Im w| < (m + n - (p + q)/2)π`, `G` is
the separating-contour integral on every line meeting no pole. -/
theorem meijerGLog_eq_foxHContour (P : MeijerGParams) (hP : P.toFoxH.Separated)
    (hΔ : 0 < P.toFoxH.delta) {w : ℂ} (hw : |w.im| < Real.pi / 2 * P.toFoxH.delta) {c : ℝ}
    (hc : P.toFoxH.LineAvoidsPoles c) :
    meijerGLog P w = foxHContour P.toFoxH c w := by
  sorry

/-- README 3.1. Holomorphy of `G` on its domain. -/
theorem differentiableOn_meijerGLog (P : MeijerGParams) (hP : P.toFoxH.Separated) :
    DifferentiableOn ℂ (meijerGLog P) P.domain := by
  sorry

/-- README 3.2. The residue formula: for pairwise incongruent `b_1, …, b_m`, `G` is a sum of
`m` regularized hypergeometric functions `ₚF̃_{q-1}` at `(-1)^{p-m-n} z`. -/
theorem meijerGLog_eq_sum_regularizedHGFun (P : MeijerGParams) (hP : P.toFoxH.Separated)
    (hb : P.bTop.Pairwise fun x y : ℂ => ∀ k : ℤ, x - y ≠ (k : ℂ)) {w : ℂ}
    (hw : P.p < P.q ∨ (P.p = P.q ∧ w.re < 0)) :
    meijerGLog P w = ∑ k : Fin P.bTop.length, P.residueCoeff k * cexp (P.bTop.get k * w) *
      Complex.regularizedHGFun (P.residueUpper k) (P.residueLower k)
        ((-1 : ℂ) ^ ((P.p : ℤ) - P.m - P.n) * cexp w) := by
  sorry

/-- README 3.3. The inversion formula `G(1/z | a; b) = G(z | 1 - b; 1 - a)`. -/
theorem meijerGLog_neg (P : MeijerGParams) (hP : P.toFoxH.Separated) {w : ℂ} (hw : w ∈ P.domain) :
    meijerGLog P (-w) = meijerGLog P.inv w := by
  sorry

/-- README 3.3. The shift formula `z^σ G(z | a; b) = G(z | a + σ; b + σ)`. -/
theorem cexp_mul_meijerGLog (P : MeijerGParams) (hP : P.toFoxH.Separated) (σ : ℂ) {w : ℂ}
    (hw : w ∈ P.domain) :
    cexp (σ * w) * meijerGLog P w = meijerGLog (P.shift σ) w := by
  sorry

/-- README 3.5. The parameters of Barnes's second lemma, `Γ(a+s)Γ(b+s)Γ(c+s)Γ(d-s)Γ(-s)/Γ(e+s)`
with `e = a + b + c + d`. -/
def barnesSecondParams (a b c d : ℂ) : MeijerGParams := ⟨[1 - d, 1], [a + b + c + d], [a, b, c], []⟩

/-- README 3.5. Barnes's second lemma on every separating contour built on a line. -/
theorem barnes_second_lemma {a b c d : ℂ}
    (h : ∀ k : ℕ, a ≠ -k ∧ b ≠ -k ∧ c ≠ -k ∧ a + d ≠ -k ∧ b + d ≠ -k ∧ c + d ≠ -k) {σ : ℝ}
    (hσ : (barnesSecondParams a b c d).toFoxH.LineAvoidsPoles σ) :
    Integrable (fun τ : ℝ => (barnesSecondParams a b c d).toFoxH.foxHIntegrand 0 (σ + τ * I)) ∧
      foxHContour (barnesSecondParams a b c d).toFoxH σ 0 =
        Gamma a * Gamma b * Gamma c * Gamma (a + d) * Gamma (b + d) * Gamma (c + d) /
          (Gamma (b + c + d) * Gamma (a + c + d) * Gamma (a + b + d)) := by
  sorry

/-! ## Layer 4: harmonic sums -/

/-- README 4.1. The Euler–Maclaurin form `Σ_{n ≥ 1} f(nx) ∼ x⁻¹ ∫₀^∞ f - f(0⁺)/2 +
Σ_k A_k ζ(-α_k) x^{α_k}` as `x → 0⁺`. -/
theorem isBigO_tsum_comp_nat_mul_sub_eulerMaclaurin {f : ℝ → ℂ} {A α : ℕ → ℂ} {f₀ : ℂ} {b : ℝ}
    (hb : 1 < b) (hfc : ContinuousOn f (Ioi 0)) (hinf : f =O[atTop] fun x => x ^ (-b))
    (hα₀ : 0 < (α 0).re) (hα : StrictMono fun k => (α k).re)
    (hαinf : Tendsto (fun k => (α k).re) atTop atTop)
    (hf : ∀ N, (fun x : ℝ => f x - f₀ - ∑ k ∈ Finset.range N, A k * (x : ℂ) ^ α k)
      =O[𝓝[>] 0] fun x => x ^ (α N).re)
    {G : ℂ → ℂ} (hGd : ∀ s : ℂ, s.re < b → s ≠ 0 → (∀ k, s ≠ -α k) → DifferentiableAt ℂ G s)
    (hGeq : ∀ s : ℂ, 0 < s.re → s.re < b → G s = mellin f s)
    (hdecay : ∀ K σ₁ σ₂ : ℝ, σ₂ < b → (fun p : ℝ × ℝ => G (p.1 + p.2 * I))
      =O[𝓟 (Icc σ₁ σ₂) ×ˢ cocompact ℝ] fun p => |p.2| ^ (-K))
    (N : ℕ) :
    (fun x : ℝ => ∑' n : ℕ, f ((n + 1) * x) - (mellin f 1 / x - f₀ / 2 +
        ∑ k ∈ Finset.range N, A k * riemannZeta (-α k) * (x : ℂ) ^ α k))
      =O[𝓝[>] 0] fun x => x ^ (α N).re := by
  sorry

end TauCetiRoadmap.MellinBarnesIntegralsMeijerGAndFoxH
